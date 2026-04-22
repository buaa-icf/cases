import { describe, it, expect } from '@ohos/hypium';
import { Model } from '../main/ets/model/Model';

export default function modelTest() {
  describe('ModelTest', () => {
    it('constructor_sets_all_model_fields', 0, () => {
      const id: number = 101;
      const uri: Resource = $r('app.media.status_bar_animation_picture0');
      const title: ResourceStr = 'Status Bar Title';
      const content: ResourceStr = 'Status Bar Content';
      const views: number = 1200;
      const likes: number = 88;
      const isLike: boolean = true;
      const collections: number = 19;
      const isCollection: boolean = false;
      const type: number = 2;

      const model: Model = new Model(
        id,
        uri,
        title,
        content,
        views,
        likes,
        isLike,
        collections,
        isCollection,
        type
      );

      expect(model.id).assertEqual(id);
      expect(model.uri).assertEqual(uri);
      expect(model.title).assertEqual(title);
      expect(model.content).assertEqual(content);
      expect(model.views).assertEqual(views);
      expect(model.likes).assertEqual(likes);
      expect(model.isLike).assertEqual(isLike);
      expect(model.collections).assertEqual(collections);
      expect(model.isCollection).assertEqual(isCollection);
      expect(model.type).assertEqual(type);
    });

    it('constructor_preserves_zero_counts_and_false_flags', 0, () => {
      const uri: Resource = $r('app.media.status_bar_animation_picture0');
      const model: Model = new Model(
        0,
        uri,
        '',
        '',
        0,
        0,
        false,
        0,
        false,
        0
      );

      expect(model.id).assertEqual(0);
      expect(model.uri).assertEqual(uri);
      expect(model.title).assertEqual('');
      expect(model.content).assertEqual('');
      expect(model.views).assertEqual(0);
      expect(model.likes).assertEqual(0);
      expect(model.isLike).assertEqual(false);
      expect(model.collections).assertEqual(0);
      expect(model.isCollection).assertEqual(false);
      expect(model.type).assertEqual(0);
    });
  });
}
