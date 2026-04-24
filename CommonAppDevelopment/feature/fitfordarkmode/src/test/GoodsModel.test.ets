/*
 * Copyright (c) 2023 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import { ProductDataModel } from '../main/ets/model/GoodsModel';

export default function GoodsModelTest() {
  describe('GoodsModelTest', () => {
    beforeAll(() => {
    });
    beforeEach(() => {
    });
    afterEach(() => {
    });
    afterAll(() => {
    });

    // 验证 constructor 正确赋值全部 5 个字段
    it('constructor_assigns_all_five_fields', 0, () => {
      const model = new ProductDataModel(
        1,
        'https://example.com/product.png',
        '深色模式商品',
        '¥49.90',
        '2000次浏览'
      );
      expect(model.id).assertEqual(1);
      expect(model.uri).assertEqual('https://example.com/product.png');
      expect(model.title).assertEqual('深色模式商品');
      expect(model.price).assertEqual('¥49.90');
      expect(model.views).assertEqual('2000次浏览');
    });

    // 验证 id 为 0 时正确赋值
    it('constructor_with_id_zero', 0, () => {
      const model = new ProductDataModel(0, 'uri', 'title', 'price', 'views');
      expect(model.id).assertEqual(0);
    });

    // 验证 id 为负数时正确赋值
    it('constructor_with_negative_id', 0, () => {
      const model = new ProductDataModel(-7, 'u', 't', 'p', 'v');
      expect(model.id).assertEqual(-7);
    });

    // 验证空字符串字段赋值
    it('constructor_with_empty_string_fields', 0, () => {
      const model = new ProductDataModel(10, '', '', '', '');
      expect(model.uri).assertEqual('');
      expect(model.title).assertEqual('');
      expect(model.price).assertEqual('');
      expect(model.views).assertEqual('');
    });

    // 验证两个独立实例字段互不干扰
    it('constructor_instances_are_independent', 0, () => {
      const model1 = new ProductDataModel(1, 'u1', 't1', 'p1', 'v1');
      const model2 = new ProductDataModel(2, 'u2', 't2', 'p2', 'v2');
      expect(model1.id).assertEqual(1);
      expect(model2.id).assertEqual(2);
      expect(model1.uri).assertEqual('u1');
      expect(model2.uri).assertEqual('u2');
      expect(model1.title).assertEqual('t1');
      expect(model2.title).assertEqual('t2');
      expect(model1.price).assertEqual('p1');
      expect(model2.price).assertEqual('p2');
      expect(model1.views).assertEqual('v1');
      expect(model2.views).assertEqual('v2');
    });

    // 验证大 id 值正确赋值
    it('constructor_with_large_id', 0, () => {
      const model = new ProductDataModel(99999, 'u', 't', 'p', 'v');
      expect(model.id).assertEqual(99999);
    });
  });
}
