class Task {
  // 1. Property (status langsung diberi nilai default 'To Do')
  String judul;
  String assignee;
  String deadline;
  String status = 'To Do';

  // 2. Constructor
  Task(this.judul, this.assignee, this.deadline);

  // 3. Method: Mengubah status menjadi In Progress
  void mulaiKerjakan() {
    status = 'In Progress';
  }

  // 4. Method: Mengubah status menjadi Done
  void selesaikan() {
    status = 'Done';
  }

  // 5. Method: Menampilkan detail task
  void tampilkanTask() {
    print('Task: $judul | Assignee: $assignee | Deadline: $deadline | Status: $status');
  }
}

void main() {
  
  var task1 = Task('Desain UI/UX Halaman Login', 'Mery', 'Besok');
  var task2 = Task('Membuat Database Backend', 'Margareta', '3 Hari Lagi');
  var task3 = Task('Menyusun Laporan Proyek', 'Ajeng', 'Minggu Depan');

  task1.mulaiKerjakan(); 
  task2.selesaikan();    

  task1.tampilkanTask();
  task2.tampilkanTask();
  task3.tampilkanTask();
}