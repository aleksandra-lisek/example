import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/group.dart';

final String _collectionName = 'groups';

class GroupRemoteService {
  final FirebaseFirestore _firestore;
  const GroupRemoteService(this._firestore);

  Future<List<GroupModel>> getGroupsFromCache(String userId) async {
    final snapshot = await _firestore
        .collection(_collectionName)
        .where('userId', isEqualTo: userId)
        .get(const GetOptions(source: Source.cache));
    return snapshot.docs
        .map((doc) => GroupModel.fromFirestore(doc, null))
        .toList();
  }

  Future<List<GroupModel>> getGroupsFromServer(String userId) async {
    final snapshot = await _firestore
        .collection(_collectionName)
        .where('userId', isEqualTo: userId)
        .get(const GetOptions(source: Source.server));
    return snapshot.docs
        .map((doc) => GroupModel.fromFirestore(doc, null))
        .toList();
  }

  Future<void> createGroupDocument(GroupModel groupData) async {
    try {
      final newGroup = _firestore.collection(_collectionName).doc(groupData.id);
      await newGroup.set(groupData.toFirestore());
    } catch (e) {
      throw Exception('Failed to create group document: $e');
    }
  }

  Future<void> updateGroupDocument(GroupModel groupData) async {
    try {
      final groupDoc = _firestore.collection(_collectionName).doc(groupData.id);
      await groupDoc.update(groupData.toFirestore());
    } catch (e) {
      throw Exception('Failed to update group document: $e');
    }
  }

  Future<void> deleteGroupDocument(String id) async {
    try {
      final groupDoc = _firestore.collection(_collectionName).doc(id);
      await groupDoc.delete();
    } catch (e) {
      throw Exception('Failed to delete group document: $e');
    }
  }

  Future<List<GroupModel>> getGroupsByUser(String userId) async {
    return await _firestore
        .collection(_collectionName)
        .where('userId', isEqualTo: userId)
        .get()
        .then((querySnapshot) {
          return querySnapshot.docs
              .map((doc) => GroupModel.fromFirestore(doc, null))
              .toList();
        });
  }

  Future<GroupModel?> getGroupById(String groupId) async {
    final doc = await _firestore.collection(_collectionName).doc(groupId).get();
    if (doc.exists) {
      return GroupModel.fromFirestore(doc, null);
    }
    return null;
  }
}
