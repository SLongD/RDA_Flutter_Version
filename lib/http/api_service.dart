import 'package:dio/dio.dart';
import 'package:flutter_start/http/models/leave_request_reponse.dart';
import 'package:flutter_start/http/models/request/leave_request.dart';
import 'package:flutter_start/http/models/request/login_request.dart';
import 'package:flutter_start/http/models/request/logout_request.dart';
import 'package:flutter_start/http/models/response/delete_response.dart';
import 'package:flutter_start/http/models/response/login_response.dart';
import 'package:flutter_start/http/models/user_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  // _________ User Service ______________
  @POST("auths/login")
  Future<LoginResponse> login(@Body() LoginRequest request);

  @GET("auths/user-info")
  Future<UserModel> getCurrentUser();

  @PATCH("auths/change-profile")
  Future<UserModel> changeProfile(@Query("imageUrl") String? imageUrl);

  // @DELETE("auths/logout")
  // Future<void> logout(@Body() LogoutRequest token);

  // _________ Leave Request Service ______________

  @GET("leave/my-leave-request?page=1&size=10")
  Future<LeaveRequestReponse> getAllLeaveRequest();

  @POST("leave/leave-request?")
  Future<LeaveRequestReponse> postLeaveRequest(@Query("shiftType")String? shiftType, @Body() LeaveRequest leaveRequest);

  @PUT("leave/leave-request/{id}")
  Future<LeaveRequestReponse> updateLeaveRequest(@Path() String? id, @Query("shiftType")String? shiftType, @Body() LeaveRequest leaveRequest);

  @DELETE("leave/leave-request/{id}")
  Future<DeleteResponse> deleteLeaveRequest(@Path() String? id);
}
