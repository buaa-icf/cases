import { describe, it, expect } from '@ohos/hypium';
import { LIST_DATA } from '../main/ets/mock/Mock';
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

    it('to_string_uses_model_id_and_title', 0, () => {
      const model: Model = new Model(
        7,
        $r('app.media.status_bar_animation_picture0'),
        'Readable Title',
        'Readable Content',
        1,
        2,
        false,
        3,
        true,
        4
      );

      expect(model.toString()).assertEqual('7  Readable Title');
    });

    it('list_data_builds_models_consumed_by_status_bar_page', 0, () => {
      expect(LIST_DATA.length).assertEqual(14);

      const firstItem: Model = LIST_DATA[0];
      const lastItem: Model = LIST_DATA[LIST_DATA.length - 1];

      expect(firstItem.id).assertEqual(0);
      expect(firstItem.views).assertEqual(66);
      expect(firstItem.likes).assertEqual(23);
      expect(firstItem.isLike).assertEqual(true);
      expect(firstItem.collections).assertEqual(66);
      expect(firstItem.isCollection).assertEqual(false);
      expect(firstItem.type).assertEqual(2);

      expect(lastItem.id).assertEqual(13);
      expect(lastItem.views).assertEqual(54);
      expect(lastItem.likes).assertEqual(15);
      expect(lastItem.isLike).assertEqual(true);
      expect(lastItem.collections).assertEqual(32);
      expect(lastItem.isCollection).assertEqual(false);
      expect(lastItem.type).assertEqual(2);
      expect(lastItem.toString()).assertEqual(lastItem.id.toString() + '  ' + lastItem.title);
    });
  });
}
