import http from 'k6/http';
import { sleep, check } from 'k6';

export const options = {
  vus: 10,      // 并发虚拟用户数
  // duration: '30s',  // 测试持续时间
};

export default function () {
  const res = http.get('https://test.k6.io', { timeout: '5s' });
  check(res, {
    'status is 200': (r) => r.status === 200,
  });
  sleep(1);
}
