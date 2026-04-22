import { describe, it, expect } from '@ohos/hypium';
import { Model } from '../main/ets/model/Model';

export default function modelTest() {
  describe('ModelTest', () => {
    it('constructor_sets_all_model_fields', 0, () => {
      const id: number = 201;
      const uri: ResourceStr = 'skeleton-cover';
      const title: ResourceStr = 'Skeleton Title';
      const content: ResourceStr = 'Skeleton Content';
      const views: number = 3200;
      const likes: number = 256;
      const isLike: boolean = true;
      const collections: number = 64;
      const isCollection: boolean = true;
      const type: number = 3;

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

    it('constructor_preserves_empty_strings_and_zero_values', 0, () => {
      const model: Model = new Model(
        0,
        '',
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
      expect(model.uri).assertEqual('');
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
