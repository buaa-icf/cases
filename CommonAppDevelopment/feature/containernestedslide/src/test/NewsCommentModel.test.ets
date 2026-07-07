import { describe, it, expect } from '@ohos/hypium';
import { NewsCommentData, NewsCommentModel } from '../main/ets/model/NewsCommentModel';
import { mockData } from '../main/ets/mock/NewsDetailData';

export default function newsCommentModelTest() {
  describe('NewsCommentModelTest', () => {
    it('constructor_sets_all_news_comment_model_fields', 0, () => {
      const id: string = 'news-comment-1';
      const url: ResourceStr = 'news-avatar';
      const user: string = 'Alice';
      const replyId: string = 'reply-1';
      const replyUser: string = 'Bob';
      const text: string = 'hello news';
      const commentTime: Date = new Date('2024-02-03T04:05:06.000Z');
      const replyList: NewsCommentData = new NewsCommentData();

      const model: NewsCommentModel = new NewsCommentModel(
        id,
        url,
        user,
        replyId,
        replyUser,
        text,
        commentTime,
        replyList
      );

      expect(model.id).assertEqual(id);
      expect(model.url).assertEqual(url);
      expect(model.user).assertEqual(user);
      expect(model.replyId).assertEqual(replyId);
      expect(model.replyUser).assertEqual(replyUser);
      expect(model.text).assertEqual(text);
      expect(model.commentTime.getTime()).assertEqual(commentTime.getTime());
      expect(model.replyList).assertEqual(replyList);
    });

    it('constructor_preserves_empty_reply_fields_and_nested_reply_list', 0, () => {
      const commentTime: Date = new Date('2025-07-08T09:10:11.000Z');
      const replyList: NewsCommentData = new NewsCommentData();
      const nestedReply: NewsCommentModel = new NewsCommentModel(
        'nested-news-1',
        'nested-avatar',
        'Nested User',
        '',
        '',
        'nested reply',
        new Date('2025-07-08T09:00:00.000Z'),
        new NewsCommentData()
      );
      replyList.pushData(nestedReply);

      const model: NewsCommentModel = new NewsCommentModel(
        'news-comment-2',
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

    it('mock_data_builds_news_comment_models_used_by_pages', 0, () => {
      const commentList: NewsCommentData = mockData();

      expect(commentList.totalCount()).assertEqual(8);

      const firstComment: NewsCommentModel = commentList.getData(0);
      const lastComment: NewsCommentModel = commentList.getData(7);

      expect(firstComment.id).assertEqual('1');
      expect(firstComment.replyId).assertEqual('');
      expect(firstComment.replyUser).assertEqual('');
      expect(firstComment.replyList.totalCount()).assertEqual(0);
      expect(commentList.getParentData('1')).assertEqual(firstComment);

      expect(lastComment.id).assertEqual('9');
      expect(commentList.getParentData('missing')).assertEqual(null);
    });

    it('news_comment_data_keeps_insert_order_after_front_insert', 0, () => {
      const commentList: NewsCommentData = new NewsCommentData();
      const firstComment: NewsCommentModel = new NewsCommentModel(
        'first-news',
        'avatar-first',
        'First User',
        '',
        '',
        'first news text',
        new Date('2026-02-01T00:00:00.000Z'),
        new NewsCommentData()
      );
      const frontComment: NewsCommentModel = new NewsCommentModel(
        'front-news',
        'avatar-front',
        'Front User',
        'first-news',
        'First User',
        'front news text',
        new Date('2026-02-02T00:00:00.000Z'),
        new NewsCommentData()
      );

      commentList.pushData(firstComment);
      commentList.addDataFirst(frontComment);

      expect(commentList.totalCount()).assertEqual(2);
      expect(commentList.getData(0)).assertEqual(frontComment);
      expect(commentList.getData(1)).assertEqual(firstComment);
      expect(commentList.getParentData('front-news')).assertEqual(frontComment);
    });
  });
}
