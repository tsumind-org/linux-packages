// Test RIÊNG của linux-packages cho cổng Bảo vệ bản quyền (bản chuẩn giữ nguyên văn ở bao-ve-ban-quyen.test.mjs).
// Chạy: node --test scripts/bao-ve-ban-quyen-rieng.test.mjs
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { findIssues } from './bao-ve-ban-quyen.mjs';

test('sửa khoá công khai kho gói (keys/) ⇒ cần phê duyệt', () => {
  assert.equal(findIssues([{ filename: 'keys/tsudev-archive-keyring.gpg', status: 'modified' }]).length, 1);
  assert.equal(findIssues([{ filename: 'keys/tsudev-archive-keyring.asc', status: 'removed' }]).length, 1);
});
