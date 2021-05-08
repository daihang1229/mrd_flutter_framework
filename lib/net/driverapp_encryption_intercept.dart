import 'dart:async';
import 'dart:convert';

import 'package:flutter_network/src/wlwg/utils/encryption_util.dart';
import 'package:jaguar_retrofit/jaguar_retrofit.dart';
import 'package:encrypt/encrypt.dart' as ENCRYPT;
import 'package:mrd_flutter_framworks/base/uitls/log_utils.dart';
import 'package:pointycastle/asymmetric/api.dart';

class DriverAppEncrytionIntercept extends Interceptor with EncryptionUtil {
  static final String headRequestKey = 'requeste';
  static final String headResponseKey = 'responsee';
  static final String headPubkey = 'headpubkey';
  static final String headPkId = 'pkid';

  String aesKey;

  String aesIv;

  bool isResponseEncryption = false;
  bool isRequestEncruyption = false;
  String pubKey;
  String pkId;

  DriverAppEncrytionIntercept() {
    aesKey = randomBit(16);
    aesIv = randomBit(16);
  }

  @override
  FutureOr after(StringResponse response) {
    if (isResponseEncryption && response.statusCode == 200) {
      String body = decryptedAes(response.body, aesKey, aesIv);

      logD("Encrytion after response $body");

      return StringResponse(
        statusCode: response.statusCode,
        bytes: utf8.encode(body),
        headers: response.headers,
        isRedirect: response.isRedirect,
        persistentConnection: response.persistentConnection,
        reasonPhrase: response.reasonPhrase,
        contentLength: response.contentLength,
        request: response.request,
        sender: response.sender,
        sent: response.sent,
        mimeType: response.mimeType,
        encoding: response.encoding,
      );
    }
    return response;
  }

  @override
  FutureOr<void> before(RouteBase route) {
    super.before(route);
    Map<String, String> head = route.getHeaders;
    isRequestEncruyption = head.remove(headRequestKey) == "true" ? true : false;
    isResponseEncryption = head.remove(headResponseKey) == "true" ? true : false;
    pubKey = head.remove(headPubkey);
    pkId = head.remove(headPkId);
    String keyIV = aesKey + aesIv;
    RSAPublicKey publicKey = ENCRYPT.RSAKeyParser().parse(pubKey) as RSAPublicKey;
    final encrypter = ENCRYPT.Encrypter(ENCRYPT.RSA(publicKey: publicKey)).encrypt(keyIV);
    print("ciphertext   ${encrypter.base64}");
    head['ciphertext'] = encrypter.base64;
    head['pkid'] = pkId;
    if (isRequestEncruyption && route is Post) {
      String request = route.getBody().toString();
      if (request != null && request.isNotEmpty) {
        request = cryptedAes(request, aesKey, aesIv);

        logD("Encrytion after request $request");

        route.body(request);
      }
    }
  }
}
