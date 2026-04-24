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
import { FriendMoment } from '../main/ets/model/BasicDataSource';

export default function BasicDataSourceTest() {
  describe('BasicDataSourceTest', () => {
    beforeAll(() => {
    });
    beforeEach(() => {
    });
    afterEach(() => {
    });
    afterAll(() => {
    });

    // 全部必填字段赋值，image 不传 —— 走 image === undefined 分支（不赋值）
    it('FriendMoment_constructor_required_fields_only', 0, () => {
      const m = new FriendMoment('id-001', 'Alice', 'avatar.png', '今天阳光明媚');
      expect(m.id).assertEqual('id-001');
      expect(m.userName).assertEqual('Alice');
      expect(m.avatar).assertEqual('avatar.png');
      expect(m.text).assertEqual('今天阳光明媚');
      expect(m.image).assertUndefined();
    });

    // image 传入值 —— 走 image !== undefined 为 true 分支（赋值）
    it('FriendMoment_constructor_with_image', 0, () => {
      const m = new FriendMoment('id-002', 'Bob', 'avatar2.png', '附近的人', 'photo.jpg');
      expect(m.id).assertEqual('id-002');
      expect(m.userName).assertEqual('Bob');
      expect(m.avatar).assertEqual('avatar2.png');
      expect(m.text).assertEqual('附近的人');
      expect(m.image).assertEqual('photo.jpg');
    });

    // 空字符串字段赋值，image 不传
    it('FriendMoment_constructor_with_empty_string_fields', 0, () => {
      const m = new FriendMoment('', '', '', '');
      expect(m.id).assertEqual('');
      expect(m.userName).assertEqual('');
      expect(m.avatar).assertEqual('');
      expect(m.text).assertEqual('');
      expect(m.image).assertUndefined();
    });

    // 空字符串 image 传入 —— 非 undefined，走赋值分支
    it('FriendMoment_constructor_with_empty_image_string', 0, () => {
      const m = new FriendMoment('id-003', 'Carol', 'av3.png', '文字动态', '');
      expect(m.image).assertEqual('');
    });

    // 两个独立实例字段互不干扰
    it('FriendMoment_constructor_instances_are_independent', 0, () => {
      const m1 = new FriendMoment('a', 'UserA', 'av1.png', 'textA', 'img1.png');
      const m2 = new FriendMoment('b', 'UserB', 'av2.png', 'textB');
      expect(m1.id).assertEqual('a');
      expect(m2.id).assertEqual('b');
      expect(m1.userName).assertEqual('UserA');
      expect(m2.userName).assertEqual('UserB');
      expect(m1.avatar).assertEqual('av1.png');
      expect(m2.avatar).assertEqual('av2.png');
      expect(m1.text).assertEqual('textA');
      expect(m2.text).assertEqual('textB');
      expect(m1.image).assertEqual('img1.png');
      expect(m2.image).assertUndefined();
    });
  });
}
