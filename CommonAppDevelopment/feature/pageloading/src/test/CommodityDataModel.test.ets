/*
 * Copyright (c) 2024 Huawei Device Co., Ltd.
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
import { CommodityDataModel } from '../main/ets/model/CommodityDataModel';

export default function CommodityDataModelTest() {
  describe('CommodityDataModelTest', () => {
    beforeAll(() => {
    });
    beforeEach(() => {
    });
    afterEach(() => {
    });
    afterAll(() => {
    });

    // 验证 constructor 正确赋值全部 6 个字段
    it('constructor_assigns_all_six_fields', 0, () => {
      const model = new CommodityDataModel(
        1,
        'https://example.com/img.png',
        '新鲜苹果',
        '¥9.90',
        '1200次浏览',
        '支持7天无理由退货'
      );
      expect(model.id).assertEqual(1);
      expect(model.uri).assertEqual('https://example.com/img.png');
      expect(model.title).assertEqual('新鲜苹果');
      expect(model.price).assertEqual('¥9.90');
      expect(model.views).assertEqual('1200次浏览');
      expect(model.insurance).assertEqual('支持7天无理由退货');
    });

    // 验证 id 为 0 时正确赋值
    it('constructor_with_id_zero', 0, () => {
      const model = new CommodityDataModel(0, 'uri', 'title', 'price', 'views', 'insurance');
      expect(model.id).assertEqual(0);
    });

    // 验证 id 为负数时正确赋值
    it('constructor_with_negative_id', 0, () => {
      const model = new CommodityDataModel(-5, 'u', 't', 'p', 'v', 'i');
      expect(model.id).assertEqual(-5);
    });

    // 验证空字符串字段赋值
    it('constructor_with_empty_string_fields', 0, () => {
      const model = new CommodityDataModel(10, '', '', '', '', '');
      expect(model.uri).assertEqual('');
      expect(model.title).assertEqual('');
      expect(model.price).assertEqual('');
      expect(model.views).assertEqual('');
      expect(model.insurance).assertEqual('');
    });

    // 验证两个独立实例字段互不干扰
    it('constructor_instances_are_independent', 0, () => {
      const model1 = new CommodityDataModel(1, 'u1', 't1', 'p1', 'v1', 'i1');
      const model2 = new CommodityDataModel(2, 'u2', 't2', 'p2', 'v2', 'i2');
      expect(model1.id).assertEqual(1);
      expect(model2.id).assertEqual(2);
      expect(model1.uri).assertEqual('u1');
      expect(model2.uri).assertEqual('u2');
      expect(model1.title).assertEqual('t1');
      expect(model2.title).assertEqual('t2');
    });

    // 验证 toString 返回 id 和 title 以两个空格拼接
    it('toString_returns_id_and_title', 0, () => {
      const model = new CommodityDataModel(42, 'uri', '商品标题', '100', '500', '无');
      expect(model.toString()).assertEqual('42  商品标题');
    });

    // 验证 toString 当 id 为 0 时的输出
    it('toString_with_id_zero', 0, () => {
      const model = new CommodityDataModel(0, 'u', '零号商品', 'p', 'v', 'i');
      expect(model.toString()).assertEqual('0  零号商品');
    });

    // 验证 toString 当 title 为空字符串时的输出
    it('toString_with_empty_title', 0, () => {
      const model = new CommodityDataModel(7, 'u', '', 'p', 'v', 'i');
      expect(model.toString()).assertEqual('7  ');
    });
  });
}
