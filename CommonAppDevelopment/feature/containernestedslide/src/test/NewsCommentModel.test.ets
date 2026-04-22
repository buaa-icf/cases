import { describe, it, expect } from '@ohos/hypium';
import { NewsCommentData, NewsCommentModel } from '../main/ets/model/NewsCommentModel';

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
  });
}
