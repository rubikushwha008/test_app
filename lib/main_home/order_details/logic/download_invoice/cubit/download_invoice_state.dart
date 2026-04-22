part of 'download_invoice_cubit.dart';

 class DownloadInvoiceState extends Equatable {
   final bool dataLoading;
  final String? error;
  const DownloadInvoiceState({
    this.dataLoading = false,
    this.error,
  });

  @override
  List<Object?> get props => [
        dataLoading,
        error,
      ];

  DownloadInvoiceState copyWith({
    bool? dataLoading,
    String? error,
  }) {
    return DownloadInvoiceState(
      dataLoading: dataLoading ?? false,
      error: error,
    );
  }
}








