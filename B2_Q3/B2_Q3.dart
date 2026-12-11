double average(List<int> marks) {
/* void average(List<int> marks) {
This line contain error beacuse this function is returning the value but it has the void return type which leads to error in the program */
  var sum = 0;
  for (final m in marks) {
    sum += m;
  }
  return sum / marks.length;
} 

void main() {
  final marks = [72, 85, 91];
  final result = average(marks);
  print('Students: ${marks.length}');
  print('Average: ${result.toStringAsFixed(1)}');
}
