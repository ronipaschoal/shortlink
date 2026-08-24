/// Outcome of a service call that never throws.
///
/// Exactly one field is set: [data] holds the result on success, [error]
/// holds a display-ready message on failure.
typedef ServiceResult<T> = ({T? data, String? error});
