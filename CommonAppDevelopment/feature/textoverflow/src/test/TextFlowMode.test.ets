import { describe, it, expect } from '@ohos/hypium';
import { CommentData, CommentModel } from '../main/ets/components/model/TextFlowMode';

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
  });
}
