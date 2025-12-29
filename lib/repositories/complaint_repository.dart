import '../models/complaint.dart';
import '../services/local_storage.dart';

abstract class ComplaintRepository {
  Future<List<Complaint>> getAll();
  Future<Complaint?> getById(String id);
  Future<void> save(Complaint complaint);
  Future<void> update(Complaint complaint);
  Future<void> delete(String id);

  static ComplaintRepository? _instance;

  static Future<ComplaintRepository> getInstance() async {
    _instance ??= LocalComplaintRepository();
    return _instance!;
  }
}

class LocalComplaintRepository implements ComplaintRepository {
  Future<List<Complaint>> _readAll() async {
    final raw = await LocalStorage.readComplaintsRaw();
    return raw.map((s) => Complaint.fromJson(s)).toList();
  }

  Future<void> _writeAll(List<Complaint> list) async {
    final raw = list.map((c) => c.toJson()).toList();
    await LocalStorage.writeComplaintsRaw(raw);
  }

  @override
  Future<List<Complaint>> getAll() async {
    return await _readAll();
  }

  @override
  Future<Complaint?> getById(String id) async {
    final all = await _readAll();
    try {
      return all.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> save(Complaint complaint) async {
    final all = await _readAll();
    all.insert(0, complaint);
    await _writeAll(all);
  }

  @override
  Future<void> update(Complaint complaint) async {
    final all = await _readAll();
    final idx = all.indexWhere((c) => c.id == complaint.id);
    if (idx >= 0) {
      all[idx] = complaint;
      await _writeAll(all);
    }
  }

  @override
  Future<void> delete(String id) async {
    final all = await _readAll();
    all.removeWhere((c) => c.id == id);
    await _writeAll(all);
  }
}
