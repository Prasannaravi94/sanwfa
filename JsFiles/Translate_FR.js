// For Translate Franch
    getData = function (key) {
        var temp = window.localStorage.getItem(key);
        var ugData = (temp != null && temp.length > 0) ? JSON.parse(temp) : null;
        return ugData;
    }
    function TranslatePG() {
        trnlat = JSON.parse(getData("Language")) || [];
        lngid = window.localStorage.getItem("tLang") || "";
        if (lngid != "") {
            trCtrls = window.localStorage.getItem("Ctrls") || ""; Ctls = trCtrls.split(',');
            for (infx = 0; infx < Ctls.length; infx++) { $(Ctls[infx]).each(function () { $s = ($(this).val()) ? $(this).val() : $(this).html(); $d = trnlat.filter(function (a) { return a["en_ln"].toLowerCase().trim() == $s.toLowerCase().trim() }); $trl = $(this).attr('tr'); if ($d.length > 0 && $trl != 'fr') { if ($(this).val()) $(this).val($d[0][lngid]); else $(this).html($d[0][lngid]); $(this).attr('tr', 'fr') } }); }
            new google.translate.TranslateElement({
                pageLanguage: 'en',
                includedLanguages: 'en,fr,es',
                layout: google.translate.TranslateElement.FloatPosition.TOP_LEFT,
                autoDisplay: false
            }, 'google_translate_element');

           // if any webservice screen then use this 
            setTimeout(function () { TranslatePG(); }, 1000);
        }
    }

function googleTranslateElementInit() {

       // setTimeout(function () { TranslatePG(); }, 500);
       ///* new google.translate.TranslateElement({
       //     pageLanguage: 'en',
       //     includedLanguages: 'en,fr',
       //     layout: google.translate.TranslateElement.FloatPosition.TOP_LEFT,
       //     autoDisplay: false
    // }, 'google_translate_element');*/
    $(document).ready(function () {
        if (window.location.hostname == "www.crm.sanclm.info" || window.location.hostname == "crm.sanclm.info") {
            setTimeout(function () {
                TranslatePG();
            }, 500);
        }
        else {
            //number filter only no translate by Ferooz
            arr = JSON.parse(window.localStorage.getItem("NumberNoTranslate"));
            lngid = window.localStorage.getItem("tLang") || "";
            trCtrls = window.localStorage.getItem("Ctrls") || ""; Ctls = trCtrls.split(',');
            for (infx = 0; infx < Ctls.length; infx++) { $(Ctls[infx]).each(function () { $s = ($(this).val()) ? $(this).val() : $(this).html().replace(/[&]nbsp;/g, ''); $dt = arr.filter(function (a) { return a == $s; }); $trl = $(this).attr('tr'); if ($dt.length > 0 && $trl != 'fr') { if ($(this).val()) { $(this).val($dt[0][lngid]); } else { $(this).html($dt[0][lngid]); $(this).addClass('notranslate'); $(this).attr('tr', 'fr') } } }); }
            new google.translate.TranslateElement({
                pageLanguage: 'en',
                includedLanguages: 'en,fr,es',
                layout: google.translate.TranslateElement.FloatPosition.TOP_LEFT,
                autoDisplay: false
            }, 'google_translate_element');
        }
    });
    }


var imported = document.createElement('script');
imported.src = '//translate.google.com/translate_a/element.js?cb=googleTranslateElementInit';
document.head.appendChild(imported);