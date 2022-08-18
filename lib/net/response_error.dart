
class ResponseError{
    int code;

    String message;

    String? ext;

    ResponseError(this.code, this.message, {this.ext});
}