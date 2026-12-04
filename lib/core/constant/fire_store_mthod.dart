// // import 'package:cloud_firestore/cloud_firestore.dart';

// // class FireStoreMthod {

// // static Future<void> addUsreToFireStore ({required Type dtoClass })async
// // {
// //    final _fireStoreInstance = FirebaseFirestore.instance;
// //    final addUser = await _fireStoreInstance
// //           .collection("users")
// //           .withConverter<dtoClass>(
// //             fromFirestore: (snapshot, _) => dtoClass.fromJson(snapshot.data()!),
// //             toFirestore: (user, _) => user.toJson(),
// //           );
// //       final String uid = credential.user!.uid;
// //       dtoClass user;
// //       final docRef = await addUser.doc(uid);
// //       final snapshot = await docRef.get();
// //       if (snapshot.exists && snapshot.data() != null) {
// //         user = await snapshot.data()!;
// //       } else {
// //         user = dtoClass(id: uid, name: name, email: email);
// //         await docRef.set(user);
// //       }
// // }

//       return

// }
