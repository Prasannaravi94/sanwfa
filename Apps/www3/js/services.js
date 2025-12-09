var fmcgServices = angular.module('fmcgServices', []);
fmcgServices.factory('phonegapReady', function($rootScope) {
    return function(fn) {
        var queue = [];
        var impl = function() {
            queue.push(Array.prototype.slice.call(arguments));
        };
        document.addEventListener('deviceready', function() {
            queue.forEach(function(args) {
                fn.apply(this, args);
            });
            impl = fn;
        }, false);
        return function() {
            return impl.apply(this, arguments);
        };
    };
});
fmcgServices.factory('navSvc', function($navigate) {
    return {
        slidePage: function(path, type) {
            $navigate.go(path, type);
        },
        back: function() {
            $navigate.back();
        }
    }
});
fmcgServices.factory('geolocation', function($rootScope, phonegapReady) {
    return {
        getCurrentPosition: phonegapReady(function(onSuccess, onError, options) {
            navigator.geolocation.getCurrentPosition(function() {
                var that = this,
                        args = arguments;
                if (onSuccess) {
                    $rootScope.$apply(function() {
                        onSuccess.apply(that, args);
                    });
                }
            }, function() {
                var that = this,
                        args = arguments;
                if (onError) {
                    $rootScope.$apply(function() {
                        onError.apply(that, args);
                    });
                }
            },
                    options);
        })
    };
});
fmcgServices.factory('notification', function($rootScope, phonegapReady) {
    return {
        alert: phonegapReady(function(message, alertCallback, title, buttonName) {
            navigator.notification.alert(message, function() {
                var that = this,
                        args = arguments;
                $rootScope.$apply(function() {
                    alertCallback.apply(that, args);
                });
            }, title, buttonName);
        }),
        confirm: phonegapReady(function(message, confirmCallback, title, buttonLabels) {
            navigator.notification.confirm(message, function() {
                var that = this,
                        args = arguments;
                $rootScope.$apply(function() {
                    confirmCallback.apply(that, args);
                });
            }, title, buttonLabels);
        }),
        beep: function(times) {
            navigator.notification.beep(times);
        },
        vibrate: function(milliseconds) {
            navigator.notification.vibrate(milliseconds);
        }
    };
});


fmcgServices.factory('fmcgAPIservice', function ($http, fmcgLocalStorage) {
    var fmcgAPI = {};
    $http.defaults.useXDomain = true;
    $http.defaults.headers.common['X-Requested-With'];
    fmcgAPI.deleteEntry = function (method, url, data) {
        var temp = window.localStorage.getItem("loginInfo");
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        var appendDS = "";
        if (userData) {
            appendDS = appendDS + "&divisionCode=" + userData.divisionCode + "&sfCode=" + userData.sfCode;
        }
        var str = {
            arc: data.arc,
            amc: data.amc
        };
        return $http({
            url: baseURL + url + appendDS,
            method: method,
            data: "data=" + encodeURIComponent(JSON.stringify(str)), //"tableName=" + data[0] + "&coloumns=" + data[1] + "&join=" + encodeURI(data[2]) + "&where=" + data[3],
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
        });
    }
    fmcgAPI.getDataList = function (method, url, data, sSF) {
        var tablistNSL = ["vwactivity_report", "vwactivity_msl_details", "vwActivity_CSH_Detail", "activity_stockist_report", "vwActivity_Unlst_Detail", "activity_doctor_report", "activity_Chemist_report", "activity_stockist_report", "activity_unlisteddoctor_Report", "vwactivity_Report_APP", "vwactivity_doctor_report_App", "vwactivity_Chemist_report_App", "vwactivity_stockist_report_App", "vwactivity_unlisteddoctor_Report_App", "activity_unlistedsample_Report", "activity_sample_report", "activity_input_report", "activity_chm_sample_report", "speciality_master", "vwActivity_Report", "Activity_POB_Report", "vwMyDayPlan", "Map_Competitor_Product","DCR_MissedDates","vwactivity_cip_details"];
        var temp = window.localStorage.getItem("loginInfo");
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        if (!sSF) sSF = ((userData.desigCode.toLowerCase() == 'mr' || (tablistNSL.indexOf(data[0]) > -1) || data.length == 0) ? userData.sfCode : userData.curSFCode)
        var appendDS = "";
        if (userData) {
            appendDS = appendDS + "&divisionCode=" + userData.divisionCode + "&sfCode=" + sSF + "&rSF=" + userData.sfCode + "&username=" + userData.user.username;
        }
        var str = {
            tableName: data[0],
            coloumns: data[1],
            today: data[4],
            join: data[2],
            where: data[3],
            or: data[5],
            wt: data[6],
            sfCode: data[7],
            orderBy: data[8]
        };
        if (tablistNSL.indexOf(data[0]) === -1) {
            str.orderBy = "[\"name asc\"]";
        }
		
		

        return $http({
            url: baseURL + url + appendDS,
            method: method,
            data: "data=" + encodeURIComponent(JSON.stringify(str).replace(/&/g,' ')), //"tableName=" + data[0] + "&coloumns=" + data[1] + "&join=" + encodeURI(data[2]) + "&where=" + data[3],
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
			
        });
    };
    fmcgAPI.getPostData = function (method, url, data) {
        var temp = window.localStorage.getItem("loginInfo");
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        var appendDS = "";
        if (userData) {
            appendDS = appendDS + "&divisionCode=" + userData.divisionCode + "&sfCode=" + userData.sfCode;
        }

        return $http({
            url: baseURL + url + appendDS,
            method: method,
            data: "data=" + encodeURIComponent(JSON.stringify(data).replace(/&/g,' ')), //"tableName=" + data[0] + "&coloumns=" + data[1] + "&join=" + encodeURI(data[2]) + "&where=" + data[3],
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
        });
    };
    pushKey = function (obj1, obj2) {
        obj1['f_key'] = obj2;
        return obj1;
    }
    addQuotes = function (data) {
        data = data ? data : "";
        return "\'" + data.toString().replace(/\'/g,"\'\'") + "\'";
    }
    fmcgAPI.updateRemark = function (method, url, data) {
        var temp = window.localStorage.getItem("loginInfo");
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        resultData = [];
        if (userData) {
            var UpdRemark = {};
            UpdRemark.SF_code = addQuotes(userData.sfCode);
            UpdRemark.remarks = addQuotes(data.remarks.replace(/'/g," ").replace(/&/g," ").replace(/"/g," "));
            UpdRemark.HalfDay_FW_Type = addQuotes(data.Halfday);
            resultData.push({ 'Activity_Report': UpdRemark });
            $http.defaults.useXDomain = true;
            return $http({
                method: method,
                url: baseURL + url,
                data: "data=" + JSON.stringify(resultData).replace(/&/g,' '),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
            });
        }
        else { alert('Kindly Login Again !...'); }
    }
    fmcgAPI.sendData= function (method, url, data) {
        var temp = window.localStorage.getItem("loginInfo");
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        var appendDS = "";
        if (userData) {
            appendDS = appendDS + "&divisionCode=" + userData.divisionCode + "&sfCode=" + userData.sfCode;
        }
        $http.defaults.useXDomain = true;
        return $http({
            method: method,
            url: baseURL + url + appendDS,
            data: "data=" + JSON.stringify(data).replace(/&/g,' '),
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
        });
    }
    fmcgAPI.updateDCRData = function (method, url, data) {
        var temp = window.localStorage.getItem("loginInfo");
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        var appendDS = "";
        if (userData) {
            appendDS = appendDS + "&divisionCode=" + userData.divisionCode + "&sfCode=" + userData.sfCode + "&username=" + userData.user.username;
        }
        $http.defaults.useXDomain = true;
        return $http({
            method: method,
            url: baseURL + url + appendDS,
            data: "data=" + JSON.stringify(data).replace(/&/g,' '),
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
        });
    }
    fmcgAPI.addMAData = function (method, url, choice, data) {
        var temp = window.localStorage.getItem("loginInfo");
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        var appendDS = "";
        if (userData) {
            appendDS = appendDS + "&divisionCode=" + userData.divisionCode + "&sfCode=" + userData.sfCode + "&username=" + userData.user.username;
        }
        var resultData = [];
        switch (choice) {
            case "1":
                var chemists_master = {};
				chemists_master.subordinate = data.subordinate.selected.id;
                chemists_master.town_code = addQuotes(data.cluster.selected.id);
                chemists_master.chemists_name = addQuotes(data.name);
                chemists_master.Chemists_Address1 = addQuotes(data.address);
			    chemists_master.cat_code = addQuotes(data.category.selected.id);
                chemists_master.contactperson = addQuotes(data.contactperson);
                chemists_master.Chemists_Phone = addQuotes(data.phone);
                resultData.push({ 'chemists_master': chemists_master });
                break;
            case "2":
                var unlisted_doctor_master = {};
				unlisted_doctor_master.subordinate = data.subordinate.selected.id;
                unlisted_doctor_master.town_code = addQuotes(data.cluster.selected.id);
                unlisted_doctor_master.unlisted_doctor_name = addQuotes(data.name);
                unlisted_doctor_master.unlisted_cat_code = addQuotes(data.category.selected.id);
                unlisted_doctor_master.unlisted_specialty_code = addQuotes(data.speciality.selected.id);
                unlisted_doctor_master.unlisted_qulifi = addQuotes(data.qulification.selected.id);
                unlisted_doctor_master.unlisted_class = addQuotes(data.class.selected.id);
				   unlisted_doctor_master.unlisted_address = addQuotes(data.address);
				      unlisted_doctor_master.unlisted_phone = addQuotes(data.phone);
                resultData.push({ 'unlisted_doctor_master': unlisted_doctor_master });
				
                break;
            case "3":
                var tbMyDayPlan = {};
                tbMyDayPlan.wtype = addQuotes(data.worktype);
                tbMyDayPlan.sf_member_code = addQuotes(data.subordinateid);
                tbMyDayPlan.cluster = addQuotes(data.clusterid);
                tbMyDayPlan.remarks = addQuotes(data.remarks);
				   tbMyDayPlan.callplanned = addQuotes(data.callplanned);
                tbMyDayPlan.FWFlg = addQuotes(data.FWFlg);
                tbMyDayPlan.ClstrName = addQuotes(data.ClstrName);
                var endate = new Date(data['entryDate']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                tbMyDayPlan.dcr_activity_date = addQuotes(dateStr);
                tbMyDayPlan.location = data.location;
                 
                resultData.push({ 'tbMyDayPlan': tbMyDayPlan });
                break;
            case "4":
                var endate = new Date(data['RCPADt']);
                var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                var tbRCPADetails = {};
                tbRCPADetails.ChmId = addQuotes(data.ChmId);
                tbRCPADetails.ChmName = addQuotes(data.ChmName);
                tbRCPADetails.DrId = addQuotes(data.DrId);
                tbRCPADetails.DrName = addQuotes(data.DrName);
                tbRCPADetails.RCPADt = addQuotes(dateStr);
                tbRCPADetails.ourBrnd = addQuotes(data.ourBrnd);
                tbRCPADetails.ourBrndNm = addQuotes(data.ourBrndNm);

                tbRCPADetails.CmptrName = addQuotes(data.CmptrName);
                tbRCPADetails.CmptrBrnd = addQuotes(data.CmptrBrnd);
                tbRCPADetails.CmptrQty = addQuotes(data.CmptrQty);
                tbRCPADetails.CmptrPOB = addQuotes(data.CmptrPOB);
                tbRCPADetails.CmptrPriz = addQuotes(data.CmptrPriz);
                tbRCPADetails.Remark = addQuotes(data.Remark);
                resultData.push({ 'tbRCPADetails': tbRCPADetails });
                break;
            case "5":
                var tbRemdrCall = {};
                tbRemdrCall.Doctor_ID = addQuotes(data.DrId);
                tbRemdrCall.WWith = addQuotes(data.JntWrkCds);
                tbRemdrCall.WWithNm = addQuotes(data.JntWrkNms);
                tbRemdrCall.Prods = addQuotes(data.ProdCds);
                tbRemdrCall.ProdsNm = addQuotes(data.ProdNms);
                tbRemdrCall.Remarks = addQuotes(data.Remark);
                tbRemdrCall.location = addQuotes(data.location);
                resultData.push({ 'tbRemdrCall': tbRemdrCall });
                break;
            case "6":
                var Map_GEO_Customers = {};
                Map_GEO_Customers.Cust_Code = addQuotes(data.id);
                Map_GEO_Customers.lat = addQuotes(data.lat);
                Map_GEO_Customers.long = addQuotes(data.long);
				  Map_GEO_Customers.imge_name = addQuotes(data.imge_name);
				
                Map_GEO_Customers.StatFlag = '0';
                resultData.push({ 'Map_GEO_Customers': Map_GEO_Customers });
                break;
            case "7":
                var endate = new Date(data['DtTm']);
                var tbTrackLoction = {};
                var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                tbTrackLoction.SF_code = addQuotes(data.SF_code);
                tbTrackLoction.SF_Name = addQuotes(data.SF_Name);
                tbTrackLoction.DtTm = addQuotes(dateStr);
                tbTrackLoction.Lat = addQuotes(data.Lat);
                tbTrackLoction.Lon = addQuotes(data.Lon);
                resultData.push({ 'tbTrackLoction': tbTrackLoction });
                break;
            case "8":
                var LeaveForm = {};
                LeaveForm.Leave_Type = addQuotes(data.Leave_Type);
                LeaveForm.From_Date = data.From_Date;
                LeaveForm.To_Date = addQuotes(data.To_Date);
                LeaveForm.Reason = addQuotes(data.Reason);
                LeaveForm.address = addQuotes(data.address);
                LeaveForm.No_of_Days = data.No_of_Days;
              
                resultData.push({ 'LeaveForm': LeaveForm });
                break;
            case "9":
                var LeaveApproval = {};
                LeaveApproval.From_Date = data.LA.From_Date;
                LeaveApproval.To_Date = addQuotes(data.LA.To_Date);
                LeaveApproval.No_of_Days = data.LA.LeaveDays;
                LeaveApproval.Sf_Code = data.LA.Sf_Code;
                resultData.push({ 'LeaveApproval': LeaveApproval });
                break;
            case "10":
                var LeaveReject = {};
                LeaveReject.From_Date = data.LA.From_Date;
                LeaveReject.To_Date = addQuotes(data.LA.To_Date);
                LeaveReject.No_of_Days = data.LA.LeaveDays;
                LeaveReject.reason = addQuotes(data.reason);
                LeaveReject.Sf_Code = data.LA.Sf_Code;


                resultData.push({ 'LeaveReject': LeaveReject });
                break;
            case "11":
                var Tour_Plan = {};
                Tour_Plan.worktype_code = addQuotes(data.worktype_code);
                Tour_Plan.worktype_name = addQuotes(data.worktype_name);
                Tour_Plan.worktype_code2 = addQuotes(data.worktype_code2);
                Tour_Plan.worktype_name2 = addQuotes(data.worktype_name2);
                Tour_Plan.worktype_code3 = addQuotes(data.worktype_code3);
                Tour_Plan.worktype_name3 = addQuotes(data.worktype_name3);
                Tour_Plan.Worked_with_Code = addQuotes(data.Worked_with_Code);
                Tour_Plan.Worked_with_Name = addQuotes(data.Worked_with_Name);
                Tour_Plan.RouteCode = addQuotes(data.RouteCode);
                Tour_Plan.RouteName = addQuotes(data.RouteName);
                Tour_Plan.RouteCode2 = addQuotes(data.RouteCode2);
                Tour_Plan.RouteName2 = addQuotes(data.RouteName2);
                Tour_Plan.RouteCode3 = addQuotes(data.RouteCode3);
                Tour_Plan.RouteName3 = addQuotes(data.RouteName3);
                Tour_Plan.sfName = addQuotes(data.sfName);
                Tour_Plan.objective = addQuotes(data.remarks);
                Tour_Plan.Tour_Date = addQuotes(data.date);
					 Tour_Plan.DoctorCode = addQuotes(data.DoctorCode);
                Tour_Plan.DoctorName = addQuotes(data.DoctorName);
                //  Tour_Plan.Market = addQuotes(data.market);
                resultData.push({ 'Tour_Plan': Tour_Plan });
                break;
            case "12":
                var TourPlanSubmit = {};
                resultData.push({ 'TourPlanSubmit': TourPlanSubmit });
                break;
            case "13":
                var TPApproval = {};
                resultData.push({ 'TPApproval': TPApproval });
                break;
            case "14":
                var TPReject = {};
                TPReject.reason = addQuotes(data.reason);
                resultData.push({ 'TPReject': TPReject });
                break;
            case "15":
                var DCRApproval = {};
                resultData.push({ 'DCRApproval': DCRApproval });
                break;
            case "16":
                var DCRReject = {};
                DCRReject.reason = addQuotes(data.reason);
                resultData.push({ 'DCRReject': DCRReject });
                break;
            case "17":
                var TP_Attendance = {}
                TP_Attendance.lat = addQuotes(data.lat);
                TP_Attendance.long = addQuotes(data.long);
                resultData.push({ 'TP_Attendance': TP_Attendance });
break;
            case "18":
                var MCL_Details = {};
                MCL_Details.doctorCode = addQuotes(data.doctorCode);
                MCL_Details.Doc_Cat_Code = addQuotes(data.Doc_Cat_Code);
                MCL_Details.Doc_Cat_ShortName = addQuotes(data.Doc_Cat_ShortName);
                MCL_Details.Doc_QuaCode = addQuotes(data.Doc_QuaCode);
                MCL_Details.Doc_Qua_Name = addQuotes(data.Doc_Qua_Name);
                MCL_Details.Doc_Special_Code = addQuotes(data.Doc_Special_Code);
                MCL_Details.Doc_Spec_ShortName = addQuotes(data.Doc_Spec_ShortName);
                MCL_Details.Hospital_Address = addQuotes(data.Hospital_Address);
                MCL_Details.ListedDr_DOB = addQuotes(data.ListedDr_DOB);
                MCL_Details.ListedDr_DOW = addQuotes(data.ListedDr_DOW);
                MCL_Details.ListedDr_Hospital = addQuotes(data.ListedDr_Hospital);
                MCL_Details.ListedDr_RegNo = addQuotes(data.ListedDr_RegNo);
                MCL_Details.ListedDr_Sex = addQuotes(data.ListedDr_Sex);
                MCL_Details.Dr_Potential = addQuotes(data.Dr_Potential);
                MCL_Details.Dr_Contribution = addQuotes(data.Dr_Contribution);
                MCL_Details.visit_hours = addQuotes(data.visit_hours);
                MCL_Details.visit_days = addQuotes(data.visit_days);
                MCL_Details.ListedDr_Address3 = addQuotes(data.Clinic_Address);
               //MCL_Details.Visiting_Card = addQuotes("110036_IMG-20170812-WA0001.jpg");
                MCL_Details.Visiting_Card = addQuotes(data.Visiting_Card);
			    MCL_Details.ListedDr_Profile=addQuotes(data.workingplace);
                MCL_Details.Pri_Appt_Meet=addQuotes(data.Pri_Appt_Meet);
		        MCL_Details.Drs_Meet_Day=addQuotes(data.Drs_Meet_Day);
		        MCL_Details.Add_Hos_Nur=addQuotes(data.Add_Hos_Nur);
                resultData.push({ 'MCL_Details': MCL_Details });
			break;
            case "19":
                break;
            case "20":
                resultData.push({ 'expense': data });
				
			 case "21":
                var tbMyDayPlan = {};
                tbMyDayPlan.wtype = addQuotes(data.worktype);
                tbMyDayPlan.sf_member_code = addQuotes(data.subordinateid);
                tbMyDayPlan.cluster = addQuotes(data.clusterid);
                tbMyDayPlan.remarks = addQuotes(data.remarks);
                tbMyDayPlan.FWFlg = addQuotes(data.FWFlg);
                tbMyDayPlan.ClstrName = addQuotes(data.ClstrName);
                 var endate = new Date(data['entryDate']);
				 var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                tbMyDayPlan.dcr_activity_date = addQuotes(dateStr.replace(/'/g," "));
                tbMyDayPlan.location = data.location;
                 
                resultData.push({ 'tbMyDayPlan': tbMyDayPlan });
                break;
            case "22":
                var DCRTPDevReason = {};
                DCRTPDevReason.wtype = addQuotes(data.wtype);
                DCRTPDevReason.clusterid = addQuotes(data.clusterid);
                DCRTPDevReason.ClstrName = addQuotes(data.ClstrName);
                DCRTPDevReason.reason = addQuotes(data.reason);
                DCRTPDevReason.status = data.status;
                resultData.push({ 'DCRTPDevReason': DCRTPDevReason });
                break;
			case "23":
				//console.log("test"+JSON.stringify(data));
                /*var endate = new Date(data['RCPADt']);
                var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                var RCPAMain_Details = {};
                RCPAMain_Details.chemist_id = addQuotes(data[0].chemist_id);
				//console.log("hi"+JSON.stringify(data[0].chemist_id));
                RCPAMain_Details.chemist_name = addQuotes(data[0].chemist_name);
                RCPAMain_Details.doc_id = addQuotes(data[0].doc_id);
                RCPAMain_Details.doc_name = addQuotes(data[0].doc_name);
                RCPAMain_Details.RCPADt = addQuotes(dateStr[0]);
                RCPAMain_Details.obid = addQuotes(data[0].obid);
                RCPAMain_Details.obname = addQuotes(data[0].obname);
				
				 var RCPAMain_compt = {};				 
                RCPAMain_compt.comptname = addQuotes(data[0].comptname);
                RCPAMain_compt.comptid = addQuotes(data[0].comptid);
                RCPAMain_compt.comptpname = addQuotes(data[0].comptpname);
                RCPAMain_compt.comptbqty = addQuotes(data[0].comptbqty);
                RCPAMain_compt.CmptrPOB = addQuotes(data[0].CmptrPOB);
                RCPAMain_compt.comptbprice = addQuotes(data[0].comptbprice); 
                RCPAMain_compt.comptpbid = addQuotes(data[0].comptpbid);
				
				var object = $scope.angular.merge({}, RCPAMain_Details, RCPAMain_compt);
				
				console.log("nainar"+object);*/
				
                var RCPAMain_Details = {};  
				RCPAMain_Details['RCPAEntry'] = data;	
						
                resultData.push({ 'RCPAEntry':RCPAMain_Details});
                break;
                case "24":
                var CIP = {};
                CIP.name = addQuotes(data.name);
                CIP.address = addQuotes(data.address);
                CIP.cip_designation = addQuotes(data.cip_designation);
                CIP.cip_designation_id = addQuotes(data.cip_designation_id);
                CIP.cip_qualification = addQuotes(data.cip_qualification);
                CIP.cip_qualification_id = addQuotes(data.cip_qualification_id);
                CIP.cip_department = addQuotes(data.cip_department);
                CIP.cip_department_id = addQuotes(data.cip_department_id);
                CIP.cip_class= addQuotes(data.cip_class);
                CIP.cip_class_id = addQuotes(data.cip_class_id);
                CIP.home_no = addQuotes(data.home_no);
                CIP.work_no = addQuotes(data.work_no);
                CIP.mob_no = addQuotes(data.mob_no);
                CIP.home_mail = addQuotes(data.home_mail);
                CIP.work_mail = addQuotes(data.work_mail);
                CIP.territory_code = addQuotes(data.cluster.selected.id);
                CIP.territory_name = addQuotes(data.cluster.name);
                CIP.hospital_code = addQuotes(data.hospital.selected.id);
                CIP.hospital_name = addQuotes(data.hospital.name);
                resultData.push({ 'CIP': CIP });
                break;
                case "25":
                var mas_stockist = {};
                mas_stockist.territory_code = addQuotes(data.cluster.selected.id);
                mas_stockist.territory_name = addQuotes(data.cluster.name);
                mas_stockist.name = addQuotes(data.name);
                mas_stockist.address = addQuotes(data.address);
                mas_stockist.mobile = addQuotes(data.phone);
                mas_stockist.contactperson = addQuotes(data.contactperson);
                mas_stockist.designation = addQuotes(data.designation);
                resultData.push({ 'mas_stockist': mas_stockist });
                break;
                case "26":
                resultData.push({ 'Quiz_Results': data });
                break;
                case "27":
                resultData.push({ 'DevApproval': data });
                break;
                case "28":
                resultData.push({ 'Questionnaire': data });
                break;
				case "29":
					var user_update = {};
					user_update.passwd = addQuotes(data.re_password);
					resultData.push({ 'user_update': user_update });
					break;
            case "30":
                var Addexpense_Details = {};
                Addexpense_Details['AddExpense'] = data;
             
                resultData.push({ 'AddExpense_data': Addexpense_Details });
                break;
            case "31":
                var user_update = {};
                user_update.passwd = addQuotes(data.re_password);
                resultData.push({ 'user_update': user_update });
                break;
			case "32":
                var Trans_Patient_Reg_Temp = {};
				  
				 /*Mode_Patient,Division_Code, Created_Date, Entry_Mode, Active_Flag, SF_Code, SF_Name_HQ_Desig*/
                Trans_Patient_Reg_Temp.Hospital_Branch_ID = addQuotes(data.hospitBranch.selected.id);
				Trans_Patient_Reg_Temp.Hospital_Name = addQuotes(data.hospitBranch.name);
				Trans_Patient_Reg_Temp.Name_Of_Patient = addQuotes(data.Name_Of_Patient);
				Trans_Patient_Reg_Temp.ID_No = addQuotes(data.ID_No);
			    Trans_Patient_Reg_Temp.Patient_Town = addQuotes(data.Patient_Town);
				Trans_Patient_Reg_Temp.Patient_Mobile_No = addQuotes(data.Patient_Mobile_No);
				Trans_Patient_Reg_Temp.Patient_Age = addQuotes(data.Patient_Age);
			    Trans_Patient_Reg_Temp.Patient_Guardian_Name = addQuotes(data.Patient_Guardian_Name);
				Trans_Patient_Reg_Temp.Patient_Email_ID = addQuotes(data.Patient_Email_ID);
				Trans_Patient_Reg_Temp.Patient_G_Mobile_No = addQuotes(data.Patient_G_Mobile_No);
				Trans_Patient_Reg_Temp.Ref_Hospital_Name = addQuotes(data.Ref_Hospital_Name);
				Trans_Patient_Reg_Temp.Ref_Doc_Town = addQuotes(data.Ref_Doc_Town);
				Trans_Patient_Reg_Temp.Ref_Doc_Mobile_No = addQuotes(data.Ref_Doc_Mobile_No);
				Trans_Patient_Reg_Temp.Ref_Doc_Remarks = addQuotes(data.Ref_Doc_Remarks);
				Trans_Patient_Reg_Temp.Ref_Doc_Add_Info = addQuotes(data.Ref_Doc_Add_Info);
				if(data.refDoctor.selected.id==undefined||data.refDoctor.selected.id==null||data.refDoctor.selected.id=="")
					Trans_Patient_Reg_Temp.Ref_Doc_ID=0
				else
				Trans_Patient_Reg_Temp.Ref_Doc_ID = data.refDoctor.selected.id;
				Trans_Patient_Reg_Temp.Ref_Doc_Name = addQuotes(data.refDoctor.name);
				Trans_Patient_Reg_Temp.Ref_To_Whome = addQuotes(data.Ref_To_Whome);  
				Trans_Patient_Reg_Temp.Ref_To_Whome_Id = addQuotes(data.Ref_To_Whome_Id);   
				Trans_Patient_Reg_Temp.Ref_To_Whome_Speciality = addQuotes(data.Ref_To_Whome_Speciality);
					Trans_Patient_Reg_Temp.Ref_To_Whome_Speciality_Id = addQuotes(data.Ref_To_Whome_Speciality_Id);
				Trans_Patient_Reg_Temp.sign_of_respect = addQuotes(data.sign_of_respect);
				Trans_Patient_Reg_Temp.Hosp_Channel_Id = addQuotes(data.Hosp_Channel_Id);
Trans_Patient_Reg_Temp.Hosp_Channel_Name = addQuotes(data.Hosp_Channel_Name);
Trans_Patient_Reg_Temp.Ref_Source_Id = addQuotes(data.Ref_Source_Id);
Trans_Patient_Reg_Temp.Ref_Source_Name = addQuotes(data.Ref_Source_Name);
if(data.Ref_Source_Id==2){
	Trans_Patient_Reg_Temp.Amb_Loc = addQuotes(data.Amb_Loc);
Trans_Patient_Reg_Temp.Amb_Driv_Name = addQuotes(data.Amb_Driv_Name);
Trans_Patient_Reg_Temp.Amb_Driv_Contact = addQuotes(data.Amb_Driv_Contact);
Trans_Patient_Reg_Temp.Amb_Name = addQuotes(data.Amb_Name);
Trans_Patient_Reg_Temp.Amb_Code = addQuotes(data.Amb_Code);
}
else{
	data.Amb_Loc="";
	data.Amb_Driv_Name="";
	data.Amb_Driv_Contact="";
	data.Amb_Name="";
	data.Amb_Code="";
Trans_Patient_Reg_Temp.Amb_Loc = addQuotes(data.Amb_Loc);
Trans_Patient_Reg_Temp.Amb_Driv_Name = addQuotes(data.Amb_Driv_Name);
Trans_Patient_Reg_Temp.Amb_Driv_Contact = addQuotes(data.Amb_Driv_Contact);
Trans_Patient_Reg_Temp.Amb_Name = addQuotes(data.Amb_Name);
Trans_Patient_Reg_Temp.Amb_Code = addQuotes(data.Amb_Code);
}
if(data.Ref_Source_Id==1){
Trans_Patient_Reg_Temp.Source_Doctor_Name = addQuotes(data.Source_Doctor_Name);
Trans_Patient_Reg_Temp.Source_Doctor_Code = addQuotes(data.Source_Doctor_Code);
Trans_Patient_Reg_Temp.Source_Doctor_Contact_No = addQuotes(data.Source_Doctor_Contact_No);
Trans_Patient_Reg_Temp.Source_Doctor_Special = addQuotes(data.Source_Doctor_Special);
Trans_Patient_Reg_Temp.Source_Doctor_Hosp = addQuotes(data.Source_Doctor_Hosp);
}
else{
	data.Source_Doctor_Name="";
	data.Source_Doctor_Code="";
	data.Source_Doctor_Contact_No="";
	data.Source_Doctor_Special="";
	data.Source_Doctor_Hosp="";
	Trans_Patient_Reg_Temp.Source_Doctor_Name = addQuotes(data.Source_Doctor_Name);
Trans_Patient_Reg_Temp.Source_Doctor_Code = addQuotes(data.Source_Doctor_Code);
Trans_Patient_Reg_Temp.Source_Doctor_Contact_No = addQuotes(data.Source_Doctor_Contact_No);
Trans_Patient_Reg_Temp.Source_Doctor_Special = addQuotes(data.Source_Doctor_Special);
Trans_Patient_Reg_Temp.Source_Doctor_Hosp = addQuotes(data.Source_Doctor_Hosp);
}
if(data.Ref_Source_Id==3){
Trans_Patient_Reg_Temp.Source_Others_Name = addQuotes(data.Source_Others_Name);

Trans_Patient_Reg_Temp.Source_Others_Code = addQuotes(data.Source_Others_Code);
Trans_Patient_Reg_Temp.Source_Others_Contact_Name = addQuotes(data.Source_Others_Contact_Name);
Trans_Patient_Reg_Temp.Source_Others_Contact_No = addQuotes(data.Source_Others_Contact_No);
Trans_Patient_Reg_Temp.Source_Others_Location = addQuotes(data.Source_Others_Location);
}
else{
	data.Source_Others_Name="";
	data.Source_Others_Contact_No="";
	data.Source_Others_Location="";
	data.Source_Others_Code="";
	data.Source_Others_Contact_Name="";
	Trans_Patient_Reg_Temp.Source_Others_Name = addQuotes(data.Source_Others_Name);
Trans_Patient_Reg_Temp.Source_Others_Contact_No = addQuotes(data.Source_Others_Contact_No);
Trans_Patient_Reg_Temp.Source_Others_Location = addQuotes(data.Source_Others_Location);
}
if(data.Ref_Source_Id==4){
Trans_Patient_Reg_Temp.Source_ULDoctor_Name = addQuotes(data.Source_ULDoctor_Name);
Trans_Patient_Reg_Temp.Source_ULDoctor_Code = addQuotes(data.Source_ULDoctor_Code);
Trans_Patient_Reg_Temp.Source_ULDoctor_Contact_No = addQuotes(data.Source_ULDoctor_Contact_No);
Trans_Patient_Reg_Temp.Source_ULDoctor_Special = addQuotes(data.Source_ULDoctor_Special);
Trans_Patient_Reg_Temp.Source_ULDoctor_Category = addQuotes(data.Source_ULDoctor_Category);
}
else{
	data.Source_ULDoctor_Name="";
	data.Source_ULDoctor_Code="";
	data.Source_ULDoctor_Contact_No="";
	data.Source_ULDoctor_Special="";
	data.Source_ULDoctor_Category="";
	Trans_Patient_Reg_Temp.Source_ULDoctor_Name = addQuotes(data.Source_ULDoctor_Name);
Trans_Patient_Reg_Temp.Source_ULDoctor_Code = addQuotes(data.Source_ULDoctor_Code);
Trans_Patient_Reg_Temp.Source_ULDoctor_Contact_No = addQuotes(data.Source_ULDoctor_Contact_No);
Trans_Patient_Reg_Temp.Source_ULDoctor_Special = addQuotes(data.Source_ULDoctor_Special);
Trans_Patient_Reg_Temp.Source_ULDoctor_Category = addQuotes(data.Source_ULDoctor_Category);
}
Trans_Patient_Reg_Temp.Patient_Appmt_Date = addQuotes(data.Patient_Appmt_Date);
Trans_Patient_Reg_Temp.Patient_Appmt_Date1 = addQuotes(data.Patient_Appmt_Date1);
Trans_Patient_Reg_Temp.Referred_for_Id = addQuotes(data.Referred_for_Id);
Trans_Patient_Reg_Temp.Referred_for_Name = addQuotes(data.Referred_for_Name);
//Trans_Patient_Reg_Temp.edit = data.edit;
				if(data.sl_no==undefined){
					Trans_Patient_Reg_Temp.sl_no=0;
				}
				else
					Trans_Patient_Reg_Temp.sl_no=data.sl_no;
				Trans_Patient_Reg_Temp.hq_id=addQuotes(data.hq_id);
                resultData.push({ 'Trans_Patient_Reg_Temp': Trans_Patient_Reg_Temp });
                break;
				case "33":
                var mas_referal_doctor = {};
			
                mas_referal_doctor.Ref_Doc_Name = addQuotes(data.Ref_Doc_Name);
				mas_referal_doctor.Ref_Hospital_Name = addQuotes(data.Ref_Hospital_Name);
				mas_referal_doctor.Ref_Doc_Town = addQuotes(data.Ref_Doc_Town);
				mas_referal_doctor.Ref_Doc_Mobile_No = addQuotes(data.Ref_Doc_Mobile_No);
				 resultData.push({ 'mas_referal_doctor': mas_referal_doctor });
				break;
				  case "34":
                var RefDocAppr = {};
                RefDocAppr.apprstatus = addQuotes(data.apprstatus);
				 RefDocAppr.remarks = addQuotes(data.remarks);
				  RefDocAppr.AsterId = addQuotes(data.AsterId);
				  RefDocAppr.IPNo = addQuotes(data.IPNo);	
				  RefDocAppr.AdmissionDate = addQuotes(data.AdmissionDate);
RefDocAppr.Patient_Appmt_Date = addQuotes(data.Patient_Appmt_Date);
RefDocAppr.Patient_Appmt_Date1 = addQuotes(data.Patient_Appmt_Date1);
                resultData.push({ 'RefDocAppr': RefDocAppr });
                break;
				case "35":
                var geoTagImage = {};
                geoTagImage.id = addQuotes(data.id);
				 geoTagImage.imagename = addQuotes(data.imagename);
                resultData.push({ 'geoTagImage': geoTagImage });
                break;
				
				            case "36":
                var CustTP_Attendance = {}
                CustTP_Attendance.lat = addQuotes(data.lat);
                CustTP_Attendance.long = addQuotes(data.long);
				CustTP_Attendance.id = addQuotes(data.id);
				CustTP_Attendance.name = addQuotes(data.name);
				CustTP_Attendance.remarks = addQuotes(data.remarks);
                resultData.push({ 'CustTP_Attendance': CustTP_Attendance });
break;
 case "37":
                var office_work = {}
                 office_work.wtype = addQuotes(data.worktype);
              office_work.wtypename = addQuotes(data.worktypename);
                office_work.remarks = addQuotes(data.remarks);
                office_work.FWFlg = addQuotes(data.FWFlg);
              
                var endate = new Date(data['entryDate']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                office_work.dcr_activity_date = addQuotes(dateStr);
                office_work.location = data.location;
                 
                resultData.push({ 'office_work': office_work });
break;
 case "38":
                var doctor_master = {};
				doctor_master.subordinate = data.subordinate.selected.id;
                doctor_master.town_code = addQuotes(data.cluster.selected.id);
                doctor_master.doctor_name = addQuotes(data.name);
                doctor_master.listed_cat_code = addQuotes(data.category.selected.id);
                doctor_master.listed_specialty_code = addQuotes(data.speciality.selected.id);
                doctor_master.listed_qulifi = addQuotes(data.qulification.selected.id);
                doctor_master.listed_class = addQuotes(data.class.selected.id);
				   doctor_master.listed_address = addQuotes(data.address);
				   doctor_master.listed_phone = addQuotes(data.phone);
                resultData.push({ 'doctor_master': doctor_master });
				
                break;
				
				  case "39":
                var CustTP_Attendance= {}
                CustTP_Attendance.lat = addQuotes(data.lat);
                CustTP_Attendance.long = addQuotes(data.long);
				CustTP_Attendance.id = addQuotes(data.id);
				CustTP_Attendance.name = addQuotes(data.name);
				CustTP_Attendance.remarks = addQuotes(data.remarks);
				CustTP_Attendance.checkinremarks = addQuotes(data.checkinremarks);
				   CustTP_Attendance.lat = addQuotes(data.lat_out);
                CustTP_Attendance.long = addQuotes(data.long);
				var endate = new Date(data['entryDate']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                CustTP_Attendance.dcr_activity_date = addQuotes(dateStr);
                CustTP_Attendance.location = data.location;
				  CustTP_Attendance.in = data.in;
				    CustTP_Attendance.out = data.out;
				 var endate = new Date(data['dcr_activity_date_out']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                CustTP_Attendance.dcr_activity_date_out = addQuotes(dateStr);
                 
                resultData.push({ 'CustTP_Attendance_Off': CustTP_Attendance });
break;
 case "40":
                var office_work = {}
                 office_work.wtype = addQuotes(data.worktype);
              office_work.wtypename = addQuotes(data.worktypename);
                office_work.remarks = addQuotes(data.remarks);
                office_work.FWFlg = addQuotes(data.FWFlg);
               office_work.in = data.in;
				    office_work.out = data.out;
                var endate = new Date(data['entryDate']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                office_work.dcr_activity_date = addQuotes(dateStr);
                office_work.location = data.location;
				 var endate = new Date(data['dcr_activity_date_out']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                office_work.dcr_activity_date_out = addQuotes(dateStr);
                 
                resultData.push({ 'office_work_off': office_work });
break;

				            case "41":
                var CustTP_Attendance = {}
                CustTP_Attendance.lat = addQuotes(data.lat);
                CustTP_Attendance.long = addQuotes(data.long);
				CustTP_Attendance.id = addQuotes(data.id);
				CustTP_Attendance.name = addQuotes(data.name);
				CustTP_Attendance.remarks = addQuotes(data.remarks);
				 CustTP_Attendance.in = data.in;
				    CustTP_Attendance.out = data.out;
					 var endate = new Date(data['entryDate']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                CustTP_Attendance.dcr_activity_date = addQuotes(dateStr);
                CustTP_Attendance.location = data.location;
				 var endate = new Date(data['dcr_activity_date_out']);
				var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
                CustTP_Attendance.dcr_activity_date_out = addQuotes(dateStr);
                 
                resultData.push({ 'TP_Attendance_Off': CustTP_Attendance });
break;
case "42":
                var ambulance = {};
                 ambulance.amb_name = addQuotes(data.amb_name);
				  ambulance.amb_driv_name = addQuotes(data.amb_driv_name);
				 ambulance.amb_location = addQuotes(data.amb_location);
				 ambulance.contact_num = addQuotes(data.contact_num);
                resultData.push({ 'ambulance': ambulance });
                break;
				case "43":
                var othersInsttitue = {};
                 othersInsttitue.ins_name = addQuotes(data.ins_name);
				 othersInsttitue.ins_person_name = addQuotes(data.ins_person_name);
				 othersInsttitue.ins_location = addQuotes(data.ins_location);
				 othersInsttitue.ins_contact_num = addQuotes(data.ins_contact_num);
				 				 othersInsttitue.ins_designation = addQuotes(data.ins_designation);

                resultData.push({ 'othersInsttitue': othersInsttitue });
                break;
					  case "44":
                var RefDocRej = {};
				 RefDocRej.remarks = addQuotes(data.remarks);
                resultData.push({ 'RefDocRej': RefDocRej });
                break;
        }
	
        $http.defaults.useXDomain = true;
        if (choice == 19) {
            return $http({
                url: baseURL + 'createMail' + appendDS,
                method: method,
                data: data,
                transformRequest: angular.identity,
                headers: { 'Content-Type': undefined }

            });
        }
        else {
            return $http({
                url: baseURL + url + appendDS,
                method: method,
                data: "data=" + encodeURIComponent(JSON.stringify(resultData).replace(/&/g,' ')),
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
            });
        }
    }
    fmcgAPI.saveDCRData = function (method, url, data, update) {
        var temp = window.localStorage.getItem("loginInfo");
    
        var userData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        var appendDS = "";
        if (userData) {
            appendDS = appendDS + "&divisionCode=" + userData.divisionCode + "&sfCode=" + userData.sfCode + "&username=" + userData.user.username;
        }
        if (data['worktype'] == undefined) {
            $http.defaults.useXDomain = true;
            return $http({
                url: baseURL,
                method: method,
                data: "data=",
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
            });
        }
        var activity_report_APP = {};
        activity_report_APP['Worktype_code'] = addQuotes(data['worktype']['selected']['id']);

        try {
            activity_report_APP['Town_code'] = addQuotes(data['cluster']['selected']['id']);
			activity_report_APP['town_name'] = addQuotes(data['cluster']['name']);
        }
        catch (err) {

        }
        activity_report_APP['username'] = userData.user.username;
        activity_report_APP['app_device_id'] = __DevID;
        activity_report_APP['Daywise_Remarks'] = addQuotes(data['remarks']);
        //activity_report_APP['Daywise_Remarks'] = addQuotes(data['remarks'].replace(/&/g," "));
		//console.log("test"+addQuotes(data['remarks'].replace(/&/g," ")));
		
        activity_report_APP['rx'] = addQuotes(data['rx']);
        if (data['rx'])
            activity_report_APP['rx_t'] = addQuotes(data['rx_t']);
        else
            activity_report_APP['nrx_t'] = addQuotes(data['nrx_t']);
            //activity_report_APP['Tlvst'] = addQuotes(data['Tlvst']);
        activity_report_APP['DataSF'] = addQuotes(data['subordinate']['selected']['id']);
        var endate = new Date(data['entryDate']);
        var moddate = new Date(data['modifiedDate']);
        var dateStr = endate.getFullYear() + "-" + (endate.getMonth() + 1) + "-" + endate.getDate() + " " + endate.getHours() + ":" + endate.getMinutes() + ":" + endate.getSeconds();
        var mdateStr = moddate.getFullYear() + "-" + (moddate.getMonth() + 1) + "-" + moddate.getDate() + " " + moddate.getHours() + ":" + moddate.getMinutes() + ":" + moddate.getSeconds();
        var eDate = endate.getFullYear() + "-" + ('0' + (endate.getMonth() + 1)).slice(-2) + "-" + ('0' + endate.getDate()).slice(-2) + " 00:00:00";
        activity_report_APP['dcr_activity_date'] = eDate;
        //to be s
        var activity_sample_reports = [];
        var activity_input_reports = [];
        var activity_pob_reports = [];
        var Activity_Event_Captures = [];
        var resultData = [];
        resultData.push({ 'Activity_Report_APP': activity_report_APP });
      
        var selectedC = "";
        var jointWorkString = "";
        try {
            selectedC = data['customer']['selected']['id'];
        }
        catch (err) {

        }
        if ((data['worktype']['selected']['FWFlg']).toString() !== "F") {
            selectedC = "10";
        }
        else {
            for (var t = 0, jwlen = data.jontWorkSelectedList.length; t < jwlen; t++) {
                if (t != 0)
                    jointWorkString += "$$";
                jointWorkString += data.jontWorkSelectedList[t].jointwork;

            }
        }

        var sOrdStk = '', sOrdNo = '0';
        //if ((',1,4,').indexOf(',' + selectedC + ',') > -1 && userData.AppTyp == 1) {
        if(userData.Prod_Stk_Need==0){
            if (data.OrdStk != undefined) {
                if (data.OrdStk.selected != undefined)
                {
                    sOrdStk = data['OrdStk']['selected']['id'];
                    sOrdNo = data['OrderNo'];
                    if (sOrdNo == '') sOrdNo = 0;
                }
            }
        }        
//console.log('selectedC'+selectedC);
        var tempD = parseInt(data['pob']);
        switch (selectedC) {
            case "1":
                var activity_doctor_rep = {};

                activity_doctor_rep['Doctor_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_doctor_rep['Worked_With'] = addQuotes(jointWorkString);
                activity_doctor_rep['Doc_Meet_Time'] = addQuotes(dateStr);
                activity_doctor_rep['modified_time'] = addQuotes(mdateStr);
				activity_doctor_rep['Tlvst'] = addQuotes(data.doctor.Tlvst);
                activity_doctor_rep['location'] = addQuotes(data['location']);
                activity_doctor_rep['geoaddress'] = '';///['geoaddress'].replace(/\//g,'\\\/');
               // if (userData.AppTyp == 1) {
                if(userData.Prod_Stk_Need==0){
                    activity_doctor_rep['Order_Stk'] = addQuotes(sOrdStk);
                    activity_doctor_rep['Order_No'] = addQuotes(sOrdNo);
                }
                if(userData.cip_need==0){
                    activity_doctor_rep['hospital_code'] = addQuotes(data['hospital']['selected']['id']);
                    activity_doctor_rep['hospital_name'] = addQuotes(data['hospital']['name']);
                }
                activity_doctor_rep['doctor_code'] = addQuotes(data['doctor']['selected']['id']);
   activity_doctor_rep['doctor_name'] = addQuotes(data['doctor']['name']);
				    activity_doctor_rep['town_name'] = addQuotes(data['doctor']['town_name']);
					   activity_doctor_rep['town_code'] = addQuotes(data['doctor']['town_code']);
                activity_doctor_rep['RCPAEntry'] = data['RCPAEntry'];
				activity_doctor_rep['checkinremarks'] = addQuotes(data['checkinremarks']);

                activity_doctor_rep['nextVisitDate'] = addQuotes(data['nextVisitDate']);
				  if (data.lineOfAction != undefined)
				 activity_doctor_rep['lineOfAction'] = addQuotes(data['lineOfAction']);
			  if (data.activityList != undefined){
				 activity_doctor_rep['activityNames'] = addQuotes(data['activityList']['activityNames']);
				 activity_doctor_rep['activityIds'] = addQuotes(data['activityList']['activityIds']);
				  }
                pushKey(activity_doctor_rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_Doctor_Report': activity_doctor_rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
						
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net") ? spcd : addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        Qty = data['productSelectedList'][i]['rx_qty']; tempOb['Product_Rx_Qty'] = (Qty == null) ? 0 : Qty;
                        Qty = data['productSelectedList'][i]['sample_qty']; tempOb['Product_Sample_Qty'] = (Qty == null) ? 0 : Qty;
                        Qty = data['productSelectedList'][i]['rcpa_qty']; tempOb['Product_Rcpa_Qty'] = (Qty == null) ? 0 : Qty;
                        Qty = data['productSelectedList'][i]['feedbk_id']; tempOb['feedbk_id'] = (Qty == null) ? 0 : Qty;
                        Qty = data['productSelectedList'][i]['feedbk']; tempOb['feedbk'] = (Qty == null) ? 0 : Qty;
                        activity_sample_reports.push(pushKey(tempOb, { "Activity_MSL_Code": "Activity_Doctor_Report" }));
                    }
                }
                resultData.push({ 'Activity_Sample_Report': activity_sample_reports });
                data['giftSelectedList'] = data['giftSelectedList'] || [];
                for (var i = 0, len = data['giftSelectedList'].length; i < len; i++) {
                    var tempOb = {};
                    var gfcd = data['giftSelectedList'][i]['gift'];
                    tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                    if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                    tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                    activity_input_reports.push(pushKey(tempOb, { "Activity_MSL_Code": "Activity_Doctor_Report" }));
                }
                resultData.push({ 'Activity_Input_Report': activity_input_reports });
			
                break;
            case "2":
                var activity_chemist_rep = {};
                activity_chemist_rep['Chemist_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_chemist_rep['chemist_code'] = addQuotes(data['chemist']['selected']['id']);
				 activity_chemist_rep['chemist_name'] = addQuotes(data['chemist']['name']);
				   activity_chemist_rep['town_name'] = addQuotes(data['chemist']['town_name']);
					   activity_chemist_rep['town_code'] = addQuotes(data['chemist']['town_code']);
                activity_chemist_rep['Worked_With'] = addQuotes(jointWorkString);
                activity_chemist_rep['location'] = addQuotes(data['location']);
                activity_chemist_rep['geoaddress'] = ''; //data['geoaddress'].replace(/\//g, '\\\/');
                activity_chemist_rep['Chm_Meet_Time'] = addQuotes(dateStr);
                activity_chemist_rep['modified_time'] = addQuotes(mdateStr);
                pushKey(activity_chemist_rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_Chemist_Report': activity_chemist_rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net") ? spcd : addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        Qty = data['productSelectedList'][i]['rx_qty']; tempOb['Qty'] = (Qty == null) ? 0 : Qty;
                        Qty = data['productSelectedList'][i]['sample_qty']; tempOb['Product_Sample_Qty'] = (Qty == null) ? 0 : Qty;
                        activity_pob_reports.push(pushKey(tempOb, { "activity_chemist_code": "Activity_Chemist_Report" }));
                    }
                }
                resultData.push({ 'Activity_POB_Report': activity_pob_reports });
                if (data.giftSelectedList != undefined) {
                    for (var i = 0, len = data.giftSelectedList.length; i < len; i++) {
                        var tempOb = {};
                        var gfcd = data['giftSelectedList'][i]['gift'];
                        tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                        if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                        tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                        activity_input_reports.push(pushKey(tempOb, { "activity_chemist_code": "Activity_Chemist_Report" }));
                    }
                }
                resultData.push({ 'Activity_Chm_Sample_Report': activity_input_reports });
                break;
            case "3":
                var activity_stockist_Rep = {};
                activity_stockist_Rep['Stockist_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_stockist_Rep['Worked_With'] = addQuotes(jointWorkString);
                activity_stockist_Rep['location'] = addQuotes(data['location']);
                activity_stockist_Rep['geoaddress'] = '';//data['geoaddress'].replace(/\//g, '\\\/');
                activity_stockist_Rep['stockist_code'] = addQuotes(data['stockist']['selected']['id']);
					activity_stockist_Rep['stockist_name'] = addQuotes(data['stockist']['name']);
				activity_stockist_Rep['town_name'] = addQuotes(data['stockist']['town_name']);
				activity_stockist_Rep['town_code'] = addQuotes(data['stockist']['town_code']);
                activity_stockist_Rep['Stk_Meet_Time'] = addQuotes(dateStr);
                activity_stockist_Rep['modified_time'] = addQuotes(mdateStr);
                pushKey(activity_stockist_Rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_Stockist_Report': activity_stockist_Rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net") ? spcd : addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        Qty = data['productSelectedList'][i]['rx_qty']; tempOb['Qty'] = (Qty == null) ? 0 : Qty;
                        activity_pob_reports.push(pushKey(tempOb, { "activity_stockist_code": "Activity_Stockist_Report" }));
                    }
                }
                resultData.push({ 'Activity_Stk_POB_Report': activity_pob_reports });
                if (data.giftSelectedList != undefined) {
                    for (var i = 0, len = data.giftSelectedList.length; i < len; i++) {
                        var tempOb = {};
                        var gfcd = data['giftSelectedList'][i]['gift'];
                        tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                        if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                        tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                        activity_input_reports.push(pushKey(tempOb, { "activity_stockist_code": "Activity_Stockist_Report" }));
                    }
                }
                resultData.push({ 'Activity_Stk_Sample_Report': activity_input_reports });
                break;
            case "4":
                var activity_ulDoctor_Rep = {};
                activity_ulDoctor_Rep['UnListed_Doctor_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_ulDoctor_Rep['Worked_With'] = addQuotes(jointWorkString);
                activity_ulDoctor_Rep['location'] = addQuotes(data['location']);
                activity_ulDoctor_Rep['geoaddress'] = '';//data['geoaddress'].replace(/\//g, '\\\/');
                activity_ulDoctor_Rep['UnListed_Doc_Meet_Time'] = addQuotes(dateStr);
                activity_ulDoctor_Rep['modified_time'] = addQuotes(mdateStr);

                if (userData.AppTyp == 1) {
                    activity_ulDoctor_Rep['Order_Stk'] = sOrdStk;
                    activity_ulDoctor_Rep['Order_No'] = sOrdNo;
                }
                activity_ulDoctor_Rep['uldoctor_code'] = addQuotes(data['uldoctor']['selected']['id']);
				activity_ulDoctor_Rep['uldoctor_name'] = addQuotes(data['uldoctor']['name']);
				activity_ulDoctor_Rep['town_code'] = addQuotes(data['uldoctor']['town_code']);
				activity_ulDoctor_Rep['town_name'] = addQuotes(data['uldoctor']['town_name']);
                pushKey(activity_ulDoctor_Rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_UnListedDoctor_Report': activity_ulDoctor_Rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net")?spcd:addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        tempOb['Product_Rx_Qty'] = data['productSelectedList'][i]['rx_qty'];
                        tempOb['Product_Sample_Qty'] = data['productSelectedList'][i]['sample_qty'];
                        activity_sample_reports.push(pushKey(tempOb, { "activity_msl_code": "Activity_UnListedDoctor_Report" }));
                    }
                }
                resultData.push({ 'Activity_Unlistedsample_Report': activity_sample_reports });
                data['giftSelectedList'] = data['giftSelectedList'] || [];
                for (var i = 0, len = data['giftSelectedList'].length; i < len; i++) {
                    var tempOb = {};
                    var gfcd = data['giftSelectedList'][i]['gift'];
                    tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                    if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                    tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                    activity_input_reports.push(pushKey(tempOb, { "activity_msl_code": "Activity_UnListedDoctor_Report" }));
                }
                resultData.push({ 'activity_unlistedGift_Report': activity_input_reports });
                break;
                case "5":
                var activity_cip_rep = {};

                activity_cip_rep['Doctor_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_cip_rep['Worked_With'] = addQuotes(jointWorkString);
                activity_cip_rep['Doc_Meet_Time'] = addQuotes(dateStr);
                activity_cip_rep['modified_time'] = addQuotes(mdateStr);
				activity_cip_rep['Tlvst'] = addQuotes(data.cip.Tlvst);
                activity_cip_rep['location'] = addQuotes(data['location']);
                activity_cip_rep['geoaddress'] = '';///['geoaddress'].replace(/\//g,'\\\/');
               // if (userData.AppTyp == 1) {
                if(userData.Prod_Stk_Need==0){
                    activity_cip_rep['Order_Stk'] = addQuotes(sOrdStk);
                    activity_cip_rep['Order_No'] = addQuotes(sOrdNo);
                }
                activity_cip_rep['hospital_code'] = addQuotes(data['hospital']['selected']['id']);
                activity_cip_rep['hospital_name'] = addQuotes(data['hospital']['name']);
                activity_cip_rep['doctor_code'] = addQuotes(data['cip']['selected']['id']);
                activity_cip_rep['RCPAEntry'] = data['RCPAEntry'];
                activity_cip_rep['nextVisitDate'] = addQuotes(data['nextVisitDate']);
                pushKey(activity_cip_rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_Cip_Report': activity_cip_rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
						
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net") ? spcd : addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        Qty = data['productSelectedList'][i]['rx_qty']; tempOb['Product_Rx_Qty'] = (Qty == null) ? 0 : Qty;
                        Qty = data['productSelectedList'][i]['sample_qty']; tempOb['Product_Sample_Qty'] = (Qty == null) ? 0 : Qty;
						Qty = data['productSelectedList'][i]['rcpa_qty']; tempOb['Product_Rcpa_Qty'] = (Qty == null) ? 0 : Qty;
                        activity_sample_reports.push(pushKey(tempOb, { "Activity_MSL_Code": "Activity_Cip_Report" }));
                    }
                }
                resultData.push({ 'Activity_Sample_Report': activity_sample_reports });
                data['giftSelectedList'] = data['giftSelectedList'] || [];
                for (var i = 0, len = data['giftSelectedList'].length; i < len; i++) {
                    var tempOb = {};
                    var gfcd = data['giftSelectedList'][i]['gift'];
                    tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                    if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                    tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                    activity_input_reports.push(pushKey(tempOb, { "Activity_MSL_Code": "Activity_Cip_Report" }));
                }
                resultData.push({ 'Activity_Input_Report': activity_input_reports });
                break;
                case "6":
                var activity_hosp_Rep = {};
                activity_hosp_Rep['Hosp_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_hosp_Rep['Worked_With'] = addQuotes(jointWorkString);
                activity_hosp_Rep['location'] = addQuotes(data['location']);
                activity_hosp_Rep['geoaddress'] = '';//data['geoaddress'].replace(/\//g, '\\\/');
                activity_hosp_Rep['hospital_code'] = addQuotes(data['hospital']['selected']['id']);
                activity_hosp_Rep['Hosp_Meet_Time'] = addQuotes(dateStr);
                activity_hosp_Rep['modified_time'] = addQuotes(mdateStr);
                pushKey(activity_hosp_Rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_Hosp_Report': activity_hosp_Rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net") ? spcd : addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        Qty = data['productSelectedList'][i]['rx_qty']; tempOb['Qty'] = (Qty == null) ? 0 : Qty;
                        activity_pob_reports.push(pushKey(tempOb, { "activity_hosp_code": "Activity_Hosp_Report" }));
                    }
                }
                resultData.push({ 'Activity_POB_Report': activity_pob_reports });
                if (data.giftSelectedList != undefined) {
                    for (var i = 0, len = data.giftSelectedList.length; i < len; i++) {
                        var tempOb = {};
                        var gfcd = data['giftSelectedList'][i]['gift'];
                        tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                        if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                        tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                        activity_input_reports.push(pushKey(tempOb, { "activity_hosp_code": "Activity_Hosp_Report" }));
                    }
                }
                resultData.push({ 'Activity_Hosp_Sample_Report': activity_input_reports });
                break;
				 case "7":
                var activity_amb_Rep = {};
                activity_amb_Rep['Amb_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_amb_Rep['Worked_With'] = addQuotes(jointWorkString);
                activity_amb_Rep['location'] = addQuotes(data['location']);
                activity_amb_Rep['geoaddress'] = '';//data['geoaddress'].replace(/\//g, '\\\/');
                activity_amb_Rep['ambulance_code'] = addQuotes(data['ambulance']['selected']['id']);
                activity_amb_Rep['Amb_Meet_Time'] = addQuotes(dateStr);
                activity_amb_Rep['modified_time'] = addQuotes(mdateStr);
                pushKey(activity_amb_Rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_Amb_Report': activity_amb_Rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net") ? spcd : addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        Qty = data['productSelectedList'][i]['rx_qty']; tempOb['Qty'] = (Qty == null) ? 0 : Qty;
                        activity_pob_reports.push(pushKey(tempOb, { "activity_Amb_code": "Activity_Amb_Report" }));
                    }
                }
                resultData.push({ 'Activity_POB_Report': activity_pob_reports });
                if (data.giftSelectedList != undefined) {
                    for (var i = 0, len = data.giftSelectedList.length; i < len; i++) {
                        var tempOb = {};
                        var gfcd = data['giftSelectedList'][i]['gift'];
                        tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                        if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                        tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                        activity_input_reports.push(pushKey(tempOb, { "activity_Amb_code": "Activity_Amb_Report" }));
                    }
                }
                resultData.push({ 'Activity_Amb_Sample_Report': activity_input_reports });
                break;
				case "8":
                var activity_other_Rep = {};
                activity_other_Rep['Other_POB'] = isNaN(tempD) ? 0 : tempD;
                activity_other_Rep['Worked_With'] = addQuotes(jointWorkString);
                activity_other_Rep['location'] = addQuotes(data['location']);
                activity_other_Rep['geoaddress'] = '';//data['geoaddress'].replace(/\//g, '\\\/');
                activity_other_Rep['others_code'] = addQuotes(data['othersInstitute']['selected']['id']);
                activity_other_Rep['Other_Meet_Time'] = addQuotes(dateStr);
                activity_other_Rep['modified_time'] = addQuotes(mdateStr);
                pushKey(activity_other_Rep, { "Activity_Report_Code": "'Activity_Report_APP'" });
                resultData.push({ 'Activity_Other_Report': activity_other_Rep });
                if (data.productSelectedList != undefined) {
                    for (var i = 0, len = data['productSelectedList'].length; i < len; i++) {
                        var tempOb = {};
                        var spcd = data['productSelectedList'][i]['product'];
                        tempOb['product_code'] = (Envrmnt == ".Net") ? spcd : addQuotes(spcd);
                        if (Envrmnt == ".Net") tempOb['product_Name'] = data['productSelectedList'][i]['product_Nm'];
                        Qty = data['productSelectedList'][i]['rx_qty']; tempOb['Qty'] = (Qty == null) ? 0 : Qty;
                        activity_pob_reports.push(pushKey(tempOb, { "activity_Other_code": "Activity_Other_Report" }));
                    }
                }
                resultData.push({ 'Activity_POB_Report': activity_pob_reports });
                if (data.giftSelectedList != undefined) {
                    for (var i = 0, len = data.giftSelectedList.length; i < len; i++) {
                        var tempOb = {};
                        var gfcd = data['giftSelectedList'][i]['gift'];
                        tempOb['Gift_Code'] = (Envrmnt == ".Net") ? gfcd : addQuotes(gfcd);
                        if (Envrmnt == ".Net") tempOb['Gift_Name'] = data['giftSelectedList'][i]['gift_Nm'];
                        tempOb['Gift_Qty'] = data['giftSelectedList'][i]['sample_qty'];
                        activity_input_reports.push(pushKey(tempOb, { "activity_Other_code": "Activity_Other_Report" }));
                    }
                }
                resultData.push({ 'Activity_Other_Sample_Report': activity_input_reports });
                break;
            default:

                break;
        }

        if (data.photosList != undefined) {
            for (var i = 0, len = data['photosList'].length; i < len; i++) {
                var tempOb = {};
                var imgUrl = data['photosList'][i]['imgData'];
                tempOb['imgurl'] =imgUrl.substr(imgUrl.lastIndexOf('/') + 1);
                tempOb['title'] = addQuotes(data['photosList'][i]['title']);
                tempOb['remarks'] = addQuotes(data['photosList'][i]['remarks']);
                Activity_Event_Captures.push(pushKey(tempOb, { "Activity_Report_Code": "Activity_Report_APP" }));
            }
            //resultData.push({'Activity_Event_Captures': Activity_Event_Captures});
        }
        resultData.push({ 'Activity_Event_Captures': Activity_Event_Captures });
		 var rep = new RegExp("&", 'g')
	//console.log(JSON.stringify(str).replace(rep,'test'));
	
	jstr = JSON.stringify(resultData)

        $http.defaults.useXDomain = true;
        return $http({
            url: baseURL + url + appendDS,
            method: method,
            data: "data=" + encodeURIComponent(JSON.stringify(resultData).replace(/&/g,' ')),
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' }
        });
    }


    return fmcgAPI;
});
fmcgServices.factory('generateUID', function($http) {
    var gUID = {};
    gUID.generate = function(separator) {
        var delim = separator || "-";
        function S4() {
            return (((1 + Math.random()) * 0x10000) | 0).toString(16).substring(1);
        }
        return (S4() + S4() + delim + S4() + delim + S4() + delim + S4() + delim + S4() + S4() + S4());
    };
    return gUID;
});
fmcgServices.factory('fmcgLocalStorage', function() {
    var fmcgLocalStorage = {};
    fmcgLocalStorage.addData = function(key, value)
    {
        var predata = window.localStorage.getItem(key) || "[]";
        predata = JSON.parse(predata);
        predata.push(value);
        window.localStorage.setItem(key, JSON.stringify(predata));
        return true;
    }
    fmcgLocalStorage.createData = function(key, value)
    {
        window.localStorage.setItem(key, JSON.stringify(value));
        return true;
    }

    fmcgLocalStorage.getData = function(key) {
        var temp = window.localStorage.getItem(key);
        var ugData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        return ugData;
    }
    fmcgLocalStorage.getItemCount = function(key) {
        var data = window.localStorage.getItem(key);
        if (data == null || data == undefined)
            return 0;
        var count = 0;
        count = JSON.parse(data).length;
        return count;
    }
    fmcgLocalStorage.getEntryCount = function() {
        var data = window.localStorage.getItem("draft");
        var temp = JSON.parse(data);
        var result = {};
        var obj = {'doctor_count': 0,'chemist_count': 0, 'stockist_count': 0, 'uldoctor_count': 0};
        if (temp != null && temp.length > 0)
        {
            if ((temp[0]['worktype']['selected']['FWFlg']).toString() === "F")
            {
                for (var i = 0, len = temp.length; i < len; i++)
                {
                    if(temp[i]['customer'])
                    switch (temp[i]['customer']['selected']['id'])
                    {
                        case "1":
                            obj['doctor_count']++;
                            break;
                        case "2":
                            obj['chemist_count']++;
                            break;
                        case "3":
                            obj['stockist_count']++;
                            break;
                        case "4":
                            obj['uldoctor_count']++;
                            break;
                    }
                }
                result['data'] = obj;
                result['success'] = true;
            }
            else
            {
                result['success'] = false;
                result['data'] = {};
                result['data']['daywise_remarks'] = temp[0]['remarks'];
                result['data']['worktype_code'] = temp[0]['worktype']['selected']['id'];
            }
        }
        else
        {
            result['ndata'] = true;
        }

        return result;
    }

    fmcgLocalStorage.getOutboxCount = function () {
        var data = window.localStorage.getItem("saveLater");
        var temp = JSON.parse(data);
        var result = {};
        var obj = { 'doctor_count': 0, 'chemist_count': 0, 'stockist_count': 0, 'uldoctor_count': 0 };
        if (temp != null && temp.length > 0) {
            if ((temp[0]['worktype']['selected']['FWFlg']).toString() === "F") {
                for (var i = 0, len = temp.length; i < len; i++) {
                    if (temp[i]['customer'])
                        switch (temp[i]['customer']['selected']['id']) {
                            case "1":
                                obj['doctor_count']++;
                                break;
                            case "2":
                                obj['chemist_count']++;
                                break;
                            case "3":
                                obj['stockist_count']++;
                                break;
                            case "4":
                                obj['uldoctor_count']++;
                                break;
                        }
                }
                result['data'] = obj;
                result['success'] = true;
            }
            else {
                result['success'] = false;
                result['data'] = {};
                result['data']['daywise_remarks'] = temp[0]['remarks'];
                result['data']['worktype_code'] = temp[0]['worktype']['selected']['id'];
            }
        }
        else {
            result['ndata'] = true;
        }

        return result;
    }
    return fmcgLocalStorage;
});