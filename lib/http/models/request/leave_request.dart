class LeaveRequest {
  final String? startedDate;
  final String? endedDate;
  final String? reason;

  LeaveRequest({
    required this.startedDate,
    required this.endedDate,
    required this.reason
  }); 

  Map<String, dynamic> toJson() => {
        'startedDate': startedDate,
        'endedDate': endedDate,
        'reason': reason,
  };
}