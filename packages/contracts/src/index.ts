export type ApiResponse<T> = {
  data: T;
  meta?: { requestId?: string };
};

export type ApiError = {
  code: string;
  message: string;
  requestId?: string;
};
