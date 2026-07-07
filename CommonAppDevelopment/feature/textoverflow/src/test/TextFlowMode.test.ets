import { describe, it, expect } from '@ohos/hypium';
import { CommentData, CommentModel } from '../main/ets/components/model/TextFlowMode';
import { mockData } from '../main/ets/components/mock/DetailData';

export default function textFlowModeTest() {
  describe('TextFlowModeTest', () => {
    it('constructor_sets_all_comment_model_fields', 0, () => {
      const id: string = 'comment-1';
      const url: ResourceStr = 'comment-avatar';
      const user: string = 'Alice';
      const replyId: string = 'reply-1';
      const replyUser: string = 'Bob';
      const text: string = 'hello world';
      const commentTime: Date = new Date('2024-01-02T03:04:05.000Z');
      const replyList: CommentData = new CommentData();

      const model: CommentModel = new CommentModel(id, url, user, replyId, replyUser, text, commentTime, replyList);

      expect(model.id).assertEqual(id);
      expect(model.url).assertEqual(url);
      expect(model.user).assertEqual(user);
      expect(model.replyId).assertEqual(replyId);
      expect(model.replyUser).assertEqual(replyUser);
      expect(model.text).assertEqual(text);
      expect(model.commentTime.getTime()).assertEqual(commentTime.getTime());
      expect(model.replyList).assertEqual(replyList);
    });

    it('constructor_keeps_empty_reply_values_and_nested_reply_list', 0, () => {
      const commentTime: Date = new Date('2025-06-07T08:09:10.000Z');
      const replyList: CommentData = new CommentData();
      const nestedReply: CommentModel = new CommentModel(
        'nested-1',
        'nested-avatar',
        'Nested User',
        '',
        '',
        'nested text',
        new Date('2025-06-07T08:00:00.000Z'),
        new CommentData()
      );
      replyList.pushData(nestedReply);

      const model: CommentModel = new CommentModel(
        'comment-2',
        'avatar-2',
        'Carol',
        '',
        '',
        '',
        commentTime,
        replyList
      );

      expect(model.replyId).assertEqual('');
      expect(model.replyUser).assertEqual('');
      expect(model.text).assertEqual('');
      expect(model.commentTime.getTime()).assertEqual(commentTime.getTime());
      expect(model.replyList.totalCount()).assertEqual(1);
      expect(model.replyList.getData(0)).assertEqual(nestedReply);
    });

    it('mock_data_builds_comment_models_used_by_pages', 0, () => {
      const commentList: CommentData = mockData();

      expect(commentList.totalCount()).assertEqual(9);

      const firstComment: CommentModel = commentList.getData(0);
      const lastComment: CommentModel = commentList.getData(8);

      expect(firstComment.id).assertEqual('1');
      expect(firstComment.replyId).assertEqual('');
      expect(firstComment.replyUser).assertEqual('');
      expect(firstComment.replyList.totalCount()).assertEqual(0);
      expect(commentList.getParentData('1')).assertEqual(firstComment);

      expect(lastComment.id).assertEqual('9');
      expect(commentList.getParentData('missing')).assertEqual(null);
    });

    it('comment_data_keeps_insert_order_and_parent_lookup_after_front_insert', 0, () => {
      const commentList: CommentData = new CommentData();
      const firstComment: CommentModel = new CommentModel(
        'first',
        'avatar-first',
        'First User',
        '',
        '',
        'first text',
        new Date('2026-01-01T00:00:00.000Z'),
        new CommentData()
      );
      const frontComment: CommentModel = new CommentModel(
        'front',
        'avatar-front',
        'Front User',
        'first',
        'First User',
        'front text',
        new Date('2026-01-02T00:00:00.000Z'),
        new CommentData()
      );

      commentList.pushData(firstComment);
      commentList.addDataFirst(frontComment);

      expect(commentList.totalCount()).assertEqual(2);
      expect(commentList.getData(0)).assertEqual(frontComment);
      expect(commentList.getData(1)).assertEqual(firstComment);
      expect(commentList.getParentData('front')).assertEqual(frontComment);
      expect(commentList.indexOf(firstComment)).assertEqual(1);
    });
  });
}
