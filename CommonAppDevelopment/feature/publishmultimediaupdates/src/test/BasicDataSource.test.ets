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

    // 覆盖全部必填字段赋值，image 和 video 均不传（均走 undefined 分支，不赋值）
    it('FriendMoment_constructor_required_fields_only', 0, () => {
      const m = new FriendMoment('id-001', 'Alice', 'avatar.png', '今天天气真好');
      expect(m.id).assertEqual('id-001');
      expect(m.userName).assertEqual('Alice');
      expect(m.avatar).assertEqual('avatar.png');
      expect(m.text).assertEqual('今天天气真好');
      expect(m.image).assertUndefined();
      expect(m.video).assertUndefined();
    });

    // image 传入值，video 不传：覆盖 image !== undefined 为 true 分支
    it('FriendMoment_constructor_with_image_only', 0, () => {
      const m = new FriendMoment('id-002', 'Bob', 'avatar2.png', '分享图片', 'photo.jpg');
      expect(m.id).assertEqual('id-002');
      expect(m.userName).assertEqual('Bob');
      expect(m.avatar).assertEqual('avatar2.png');
      expect(m.text).assertEqual('分享图片');
      expect(m.image).assertEqual('photo.jpg');
      expect(m.video).assertUndefined();
    });

    // video 传入值，image 不传：覆盖 video !== undefined 为 true 分支
    it('FriendMoment_constructor_with_video_only', 0, () => {
      const m = new FriendMoment('id-003', 'Carol', 'avatar3.png', '分享视频', undefined, 'clip.mp4');
      expect(m.id).assertEqual('id-003');
      expect(m.userName).assertEqual('Carol');
      expect(m.avatar).assertEqual('avatar3.png');
      expect(m.text).assertEqual('分享视频');
      expect(m.image).assertUndefined();
      expect(m.video).assertEqual('clip.mp4');
    });

    // image 和 video 均传入：两个 if 分支均为 true
    it('FriendMoment_constructor_with_image_and_video', 0, () => {
      const m = new FriendMoment('id-004', 'Dave', 'avatar4.png', '图文并茂', 'photo2.jpg', 'video2.mp4');
      expect(m.id).assertEqual('id-004');
      expect(m.userName).assertEqual('Dave');
      expect(m.avatar).assertEqual('avatar4.png');
      expect(m.text).assertEqual('图文并茂');
      expect(m.image).assertEqual('photo2.jpg');
      expect(m.video).assertEqual('video2.mp4');
    });

    // 空字符串字段赋值
    it('FriendMoment_constructor_with_empty_string_fields', 0, () => {
      const m = new FriendMoment('', '', '', '');
      expect(m.id).assertEqual('');
      expect(m.userName).assertEqual('');
      expect(m.avatar).assertEqual('');
      expect(m.text).assertEqual('');
    });

    // 两个独立实例字段互不干扰
    it('FriendMoment_constructor_instances_are_independent', 0, () => {
      const m1 = new FriendMoment('a', 'UserA', 'av1.png', 'textA', 'img1.png', 'vid1.mp4');
      const m2 = new FriendMoment('b', 'UserB', 'av2.png', 'textB');
      expect(m1.id).assertEqual('a');
      expect(m2.id).assertEqual('b');
      expect(m1.image).assertEqual('img1.png');
      expect(m2.image).assertUndefined();
      expect(m1.video).assertEqual('vid1.mp4');
      expect(m2.video).assertUndefined();
    });
  });
}
