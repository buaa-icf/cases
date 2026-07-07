import { describe, it, expect } from '@ohos/hypium';
import LazyDataSource from '../main/ets/model/LazyDataSource';
import { Model } from '../main/ets/model/Model';
import { ObservedArray } from '../main/ets/view/ObservedArray';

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

    it('to_string_uses_model_id_and_title', 0, () => {
      const model: Model = new Model(
        8,
        'skeleton-cover',
        'Readable Skeleton Title',
        'Readable Skeleton Content',
        1,
        2,
        false,
        3,
        true,
        4
      );

      expect(model.toString()).assertEqual('8  Readable Skeleton Title');
    });

    it('lazy_data_source_moves_model_instances_through_page_data_flow', 0, () => {
      const dataSource: LazyDataSource<Model> = new LazyDataSource();
      const firstItem: Model = new Model(
        1,
        'cover-1',
        'First Title',
        'First Content',
        10,
        2,
        false,
        3,
        false,
        1
      );
      const secondItem: Model = new Model(
        2,
        'cover-2',
        'Second Title',
        'Second Content',
        20,
        4,
        true,
        6,
        true,
        2
      );
      const insertedItem: Model = new Model(
        3,
        'cover-3',
        'Inserted Title',
        'Inserted Content',
        30,
        6,
        false,
        9,
        false,
        3
      );

      expect(dataSource.isEmpty()).assertEqual(true);

      dataSource.pushData(firstItem);
      dataSource.addData(0, insertedItem);

      expect(dataSource.totalCount()).assertEqual(2);
      expect(dataSource.getData(0)).assertEqual(insertedItem);
      expect(dataSource.getData(1)).assertEqual(firstItem);
      expect(dataSource.getDataList().length).assertEqual(2);

      dataSource.pushArrayData(new ObservedArray<Model>([firstItem, secondItem]));

      expect(dataSource.totalCount()).assertEqual(2);
      expect(dataSource.getData(0)).assertEqual(firstItem);
      expect(dataSource.getData(1)).assertEqual(secondItem);

      dataSource.deleteData(0);

      expect(dataSource.totalCount()).assertEqual(1);
      expect(dataSource.getData(0)).assertEqual(secondItem);

      dataSource.clear();

      expect(dataSource.isEmpty()).assertEqual(true);
    });
  });
}
