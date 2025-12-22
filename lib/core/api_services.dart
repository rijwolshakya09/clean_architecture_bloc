// import '../../config/app_settings.dart';

// final baseUrl = AppSettings.apiEndPoints;
// final baseUrlStatic = "https://ispl.bizlevate.com";
// // const baseUrl = "https://arhant.ispl.com.np/api/";
// final baseUrlWithoutApi = AppSettings.apiEndPointsWithoutAPI;

const loginUrl = "login";
const changePasswordUrl = 'user/password/change';
const attendanceUrl = "user/attendance/list";
const holidayUrl = "mobile/holiday/lists";
const getUserUrl = "get_user";
const leaveBalanceUrl = "mobile/user/leave/balance";
const requestAllUrl = "mobile/get/approval/request";
const leaveUpdateUrl = "mobile/update/approval/request";
const leaveListUrl = "mobile/all/approval/lists";
const peopleOnLeaveUrl = "mobile/people/on/leave/lists";
const branchListUrl = "mobile/branch/name/lists";
const leaveApprovalUrl = "mobile/update/approval/request";
const checkInOutUrl = "user/city/attendance/update";
const fcmTokenUrl = "user/fcm/change";
const approvalTitlesListUrl = "mobile/get/approval/titles";
const getApprovedDatesUrl = "mobile/get/approval/history/list";
const dynamicCategoryListUrl = "mobile/all/dynamic/message";

//* Reset Password *//
const passwordChangeRequestUrl = "password/reset/email";
const checkCodeUrl = "password/code/check";
const resetPasswordUrl = "password/reset";

//* PROFILE KYA URLS *//
const getDynamicFormTemplateUrl = "mobile/dynamic/form/template";
const getlocationUrl = "mobile/province/district/municipality/lists";
const addKyaUrl = "user/dynamic/form/store";
const viewKyaUrl = "user/dynamic/form/lists";
const fileUploadUrl = "Addupdate/ImageGallery";

//* KYA verification urls *//
const checkVerificationUrl = "code/verified/status";
const requestCodeUrl = "request/verify/user/detail";
const verifyCodeUrl = "code/verify/user/detail";

//* NOTIFICATION *//
const getNotificationUrl = "mobile/get/notifications";
const readAllNotificationUrl = "mobile/read/all/notifications";

//* LOCATION TRACKER *//
const locationTrackerUrl = "mobile/update/approval/gps/data";
const companyListingUrl = "mobile/company/name/lists";

//* Letter URLS *//
const certificateCategoryUrl = "mobile/employee/certificate/lists";
const certificateRequestUrl = "mobile/employee/certificate/request";
const certificateListUrl = "mobile/user/certificate/lists";

//* FAQ URLS *//
const faqUrl = "mobile/all/faqs/lists";

//* Files PDF List Main URLS *//
const filesPdfListMainUrl = "mobile/all/files";

//* Company Selection Main URLS *//
const companySelectionUrl = "company/find";

//* Expense URLS *//
const expenseTypeUrl = "mobile/all/expense/type/list";
const expenseAddUrl = "mobile/user/expense/store";
const expenseListUrl = "mobile/all/user/expense/list";

//* Staff Attendance URLS *//
const staffAttendanceUrl = "mobile/staff/attendance/lists";

//* Appraisal URLS *//
const appraisalTemplateUrl = "mobile/dynamic/appraisal/template";
const appraisalSubmitUrl = "user/appraisal/form/store";

//* Appraisal List URLS *//
const appraisalListUrl = "user/appraisal/get/appraisals";
const appraisalHistoryListUrl = "user/appraisal/get/history";

//* Library URLS *//
const appliedBooksUrl = "mobile/requested/books";
const readersListUrl = "mobile/readers/list";
const booksUrl = "mobile/all/book/lists";
const borrowBookUrl = "mobile/request/book";

//* Tutorial List URLS *//
const tutorialVideosUrl = "mobile/all/lms/lists";

//* Appointment Management URLS *//
const clientsAddUrl = "mobile/add/client";
const clientsListUrl = "mobile/all/clients/list";
const servicesListUrl = "mobile/all/services/list";
const employeesListUrl = "mobile/available/employee/list";
const addAppointmentUrl = "mobile/add/appointment";
const updateAppointmentUrl = "mobile/update/appointment";
const appointmentListUrl = "mobile/all/appointment/list";
const checkoutProcessUrl = "mobile/add/appointment/ledger";
const ledgerListUrl = "mobile/all/appointment/ledger/list";
const clientAppointmentListUrl = "mobile/client/appointment/lists";

//* TADA Report *//
const tadaReportUrl = "mobile/user/tada/report";
const tadaApplyUrl = "mobile/staff/other/visit";
const otherVisitUrl = "mobile/other/visit/lists";

//* Order List *//
const orderListUrl = "mobile/distributor/orders";
const orderUpdateUrl = "mobile/distributor/order/update";
const dispatchUpdateUrl = "mobile/distributor/dispatch/update";
const dispatchStoreMultipleUpdateUrl = "mobile/multiple/dispatch/update";
const discountUrl = "mobile/list/discounts";
const storeListUrl = "mobile/get/stores";
const stockInAddUrl = "mobile/store/order";
const multipleStockInAddUrl = "mobile/multiple/store/order";
const stockInListUrl = "mobile/store/order/lists";
const productDetailsUrl = "mobile/liquor/product/lists";
const factoryListUrl = "mobile/get/factories";
const factoryAddProductionUrl = "mobile/factory/production";
const factoryProductionListUrl = "mobile/factory/production/lists";
const dispatchListUrl = "mobile/distributor/dispatch/list";
const mixDispatchUrl = "mobile/mixed/dispatch/update";

//* LC Approval *//
const bankListUrl = "mobile/bank/names";
const lcApprovalUrl = "mobile/outlet/payment/add";

//* Distributor *//
const bulkDistributorUrl = "mobile/all/outlets/lists";
const distributorListUrl = "mobile/get/all/distributors";
const depotListUrl = "mobile/get/depots";
const distributorAvailableStockUrl = "mobile/distributor/stock/list";
const distributorPaymentUrl = "mobile/all/payment/lists";

bool showSnackbar = false;
