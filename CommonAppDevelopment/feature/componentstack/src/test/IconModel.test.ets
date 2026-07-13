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
import { IconDataModel, ProductDataModel } from '../main/ets/model/IconModel';

export default function IconModelTest() {
  describe('IconModelTest', () => {
    beforeAll(() => {
    });
    beforeEach(() => {
    });
    afterEach(() => {
    });
    afterAll(() => {
    });

    // ── IconDataModel ──────────────────────────────────────────────

    it('IconDataModel_constructor_assigns_all_four_fields', 0, () => {
      const model = new IconDataModel(1, 2, 'icon_path.png', '购物车');
      expect(model.id).assertEqual(1);
      expect(model.span).assertEqual(2);
      expect(model.icon).assertEqual('icon_path.png');
      expect(model.title).assertEqual('购物车');
    });

    it('IconDataModel_constructor_with_id_zero_and_span_zero', 0, () => {
      const model = new IconDataModel(0, 0, '', '');
      expect(model.id).assertEqual(0);
      expect(model.span).assertEqual(0);
      expect(model.icon).assertEqual('');
      expect(model.title).assertEqual('');
    });

    it('IconDataModel_constructor_with_negative_values', 0, () => {
      const model = new IconDataModel(-1, -2, 'icon.svg', '首页');
      expect(model.id).assertEqual(-1);
      expect(model.span).assertEqual(-2);
    });

    it('IconDataModel_constructor_instances_are_independent', 0, () => {
      const m1 = new IconDataModel(1, 1, 'a.png', 'A');
      const m2 = new IconDataModel(2, 3, 'b.png', 'B');
      expect(m1.id).assertEqual(1);
      expect(m2.id).assertEqual(2);
      expect(m1.span).assertEqual(1);
      expect(m2.span).assertEqual(3);
      expect(m1.icon).assertEqual('a.png');
      expect(m2.icon).assertEqual('b.png');
      expect(m1.title).assertEqual('A');
      expect(m2.title).assertEqual('B');
    });

    it('IconDataModel_constructor_with_large_span', 0, () => {
      const model = new IconDataModel(99, 100, 'big.png', '大图标');
      expect(model.span).assertEqual(100);
      expect(model.id).assertEqual(99);
    });

    // ── ProductDataModel ───────────────────────────────────────────

    it('ProductDataModel_constructor_assigns_all_five_fields', 0, () => {
      const model = new ProductDataModel(
        1,
        'https://example.com/img.png',
        '精选商品',
        '¥99.00',
        '支持7天退换'
      );
      expect(model.id).assertEqual(1);
      expect(model.uri).assertEqual('https://example.com/img.png');
      expect(model.title).assertEqual('精选商品');
      expect(model.price).assertEqual('¥99.00');
      expect(model.insurance).assertEqual('支持7天退换');
    });

    it('ProductDataModel_constructor_with_id_zero', 0, () => {
      const model = new ProductDataModel(0, 'uri', 'title', 'price', 'insurance');
      expect(model.id).assertEqual(0);
    });

    it('ProductDataModel_constructor_with_negative_id', 0, () => {
      const model = new ProductDataModel(-5, 'u', 't', 'p', 'i');
      expect(model.id).assertEqual(-5);
    });

    it('ProductDataModel_constructor_with_empty_string_fields', 0, () => {
      const model = new ProductDataModel(10, '', '', '', '');
      expect(model.uri).assertEqual('');
      expect(model.title).assertEqual('');
      expect(model.price).assertEqual('');
      expect(model.insurance).assertEqual('');
    });

    it('ProductDataModel_constructor_instances_are_independent', 0, () => {
      const m1 = new ProductDataModel(1, 'u1', 't1', 'p1', 'i1');
      const m2 = new ProductDataModel(2, 'u2', 't2', 'p2', 'i2');
      expect(m1.id).assertEqual(1);
      expect(m2.id).assertEqual(2);
      expect(m1.uri).assertEqual('u1');
      expect(m2.uri).assertEqual('u2');
      expect(m1.title).assertEqual('t1');
      expect(m2.title).assertEqual('t2');
      expect(m1.price).assertEqual('p1');
      expect(m2.price).assertEqual('p2');
      expect(m1.insurance).assertEqual('i1');
      expect(m2.insurance).assertEqual('i2');
    });

    it('ProductDataModel_toString_returns_id_and_title', 0, () => {
      const model = new ProductDataModel(42, 'uri', '堆叠商品', '100', '无');
      expect(model.toString()).assertEqual('42  堆叠商品');
    });

    it('ProductDataModel_toString_with_id_zero', 0, () => {
      const model = new ProductDataModel(0, 'u', '零号', 'p', 'i');
      expect(model.toString()).assertEqual('0  零号');
    });

    it('ProductDataModel_toString_with_empty_title', 0, () => {
      const model = new ProductDataModel(7, 'u', '', 'p', 'i');
      expect(model.toString()).assertEqual('7  ');
    });
  });
}
