int singleNumber(List<int> nums) {
  Map<int, int> mp = {};
  for (int num in nums) {
    if (mp.containsKey(num)) {
      mp[num] = mp[num]! + 1;
    } else {
      mp[num] = 1;
    }
  }
  for (var entry in mp.entries) {
    if (entry.value == 1) {
      return entry.key;
    }
  }

  return -1;
}

void main() {
  print(singleNumber([2, 2, 1]));
}
