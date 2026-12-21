Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876000;
	b=xKsAGti3GDA8XGgzh3v7I9EunjnaDleNsuiwKXIIg/9MYm6WrUVfvFW0g8AzICh3vBcd
	 +g3GFq0EjRdDmNWFwsnlIYbDY2QH8fk92fv76p2pqU1hdRAknT3Czf745MSL5e8ULvkYi
	 V6VryGdf6gPiBBEy3yd/dSk3zKJggqQ+dQSpoC7SPDePk5btFZJeyxTWahZMqW295spsL
	 ho/DVTXLIN0dZeAwiuc30La6pdjPucoHy3eoCSm63mkU0S+QEnWTxV3jJximVjQ8c6SsJ
	 phjjE30/fWqxUvC1Cx5LmniIddafGEU8o94nKJP4bthVdS0vOpX5AmNjxAeI3lQ0u/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v/gsrv8gLECmumXrgeT67TeZJogTyg8+yP6+IshZaAw=;
	b=pHv+uQw4NfymWLZ13JMyxA29QyQGFrUdtri3MSfg9CX1qh3rEew+4qqvEySI6mKprkDC
	 dKE9sNH5aoWT/80gx/tKB1sPVQiSasdXBzZnCdbVexoQgFJJktOruWX4KGi/6hTwfQipQ
	 6SyxmB/KTsOB2M8N3IvmjqjZqI0pqwQStzFAJuxNr95UDFF5TQIw9/5+Jmw87khQqBzIx
	 HznjfhABZRCVZTnBvNbdrWf4eA2GfJMCgUxtuP8F4K81MxVEooaEvYru8onNxlcmSjYDb
	 gkZVZ/nh7Pv+OJY5kdGjonlJ6vmFutg8gkfcRJITdxIhFc0m5uf0ORkpwZeB+wLh2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gS4oCMpT;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6A4606DA64
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 18:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E6A4606DA64
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gS4oCMpT
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUFkg2024079
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=v/gsrv8gLECmumXrg
	eT67TeZJogTyg8+yP6+IshZaAw=; b=gS4oCMpTA/8jsfeomfiIZoScBmH9ROhNv
	3xmw4eu7UUw0EffpxCgE6csC5VCsBzH+DWw3t7yE/KH1HeiPZkBfz918M6UVBvFY
	IStsnjYsBmaXKtXOmfZDA/oo6CjBff4m67KTqC/uHNZjOrMueUZTJaCaTdyS+pE4
	ItqIpFvPGzQIcFkPl0fwpx0bSNNjlIlxDIaLlsoyhM6aT5o0yNSczc/NjK1fy9I2
	9Qhvs+nlKjaeKuaH7bNuG1ssb6JnL8Y3Lwe+JhlsW8rJf+Dz9tfPR6PVS1Ci0Wo3
	Rso8Aqya7dclPJgtOUuOtAvIjt9pPYgiftmAuPSzVUlUYV67z7Qiw==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueq6tc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:59 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYI962495274
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:58 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffwn45-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:58 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLHxvd421299906
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:59:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1039E5805F;
	Mon, 21 Dec 2026 17:59:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 04D7B58054;
	Mon, 21 Dec 2026 17:59:56 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.247.60])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:59:55 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v1 4/4] s390/pci: Report zPCI status without holding device and state locks
Date: Mon, 21 Dec 2026 09:59:48 -0800
Message-ID: <20261221175948.925-5-alifm@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221175948.925-1-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX+TRXRt+COip7
 xGvpPYxTnsbmfOXDyX3weQxJPVcPBRwzd0Aq5dOypcbkOUI+wfFk9LQc0uShxoh5Kq22haV7Nwe
 Wip56GCB0vm0Jc7YBpKPhqiqLM7LjhGySu1BEdgqDyAc+Lku8zmFeqjC4+2yZLCS8XpgfjIu8vU
 65CDWYVBojMX+/LpAG0kLqaj1kB9667t0SDDMd/rV8XXgpxh/T+fOl5EmAn3K9kq8hCJ2bEBkY1
 lykQDKsTjrseODPGBNKi0X29kN8CsIwsaSGDR6DjOWifOxpGIYMDPZujEpUchWH12WQ1HkU+Wl2
 Utsh/AKjVb6OkCKP0ACuC406idF09cnI5ScRdmBDUWRMbKDl3Wb06rbiVZKjG2xydKRqi2oxxST
 MNYxHbKKJ8zyTccdOjBCvjVNqiYPM7K9T0hdoej6sCrUcZQ2Q/5n5zIOywikGcy960NyT8oHcLU
 LqHmbByW6EonYQ1jbaw==
X-Proofpoint-ORIG-GUID: UOs40UQWDDnnWr9aInHAUdV9si_sApeW
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b29691f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8 a=4VqdFAGX23JLUcY-ZhAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX7QbliFbRFBKi
 t7w+3XGTeQCYYVDLw1b0kquk0oBjG7MbTDPtLcXb6N/Kon52MXcKywjoI7XBXmVi7xmr2JAeqwh
 AqZs+1yWqwWdTUxJwwZLpSIsB+HUo5I=
X-Proofpoint-GUID: UOs40UQWDDnnWr9aInHAUdV9si_sApeW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Currently zpci_report_status() is called with the PCI device lock and the
zdev state_lock held. The status is sent as an SCLP Write Event, which is
issued asynchronously, but we wait for it to complete. Both locks are
therefore held for the whole duration of the SCLP request.

But this is not necessary. The report only needs the driver name and error
state, which are protected by the PCI device lock, and the function handle
and id, which are protected by the zdev state_lock. The function id does
not change for the lifetime of the zPCI device and the function handle can
be accessed locklessly.

Collect that information while the locks are held, and send the report
after they are released.

Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
---
 arch/s390/pci/pci_event.c  | 16 +++++++++++-----
 arch/s390/pci/pci_report.c | 38 ++++++++++++++++++++++++--------------
 arch/s390/pci/pci_report.h |  4 +++-
 3 files changed, 38 insertions(+), 20 deletions(-)

diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
index 2c790e0d35b8..27f97149369e 100644
--- a/arch/s390/pci/pci_event.c
+++ b/arch/s390/pci/pci_event.c
@@ -208,10 +208,11 @@ static pci_ers_result_t zpci_event_do_reset(struct pci_dev *pdev,
  * multi-function devices.
  */
 static pci_ers_result_t zpci_event_attempt_error_recovery(struct pci_dev *pdev,
-							  struct zpci_ccdf_err *ccdf)
+							  struct zpci_ccdf_err *ccdf,
+							  char *buf,
+							  size_t size)
 {
 	pci_ers_result_t ers_res = PCI_ERS_RESULT_DISCONNECT;
-	struct zpci_dev *zdev = to_zpci(pdev);
 	bool mediated_recovery = false;
 	char *status_str = "success";
 	struct pci_driver *driver;
@@ -297,7 +298,7 @@ static pci_ers_result_t zpci_event_attempt_error_recovery(struct pci_dev *pdev,
 		driver->err_handler->resume(pdev);
 	pci_uevent_ers(pdev, PCI_ERS_RESULT_RECOVERED);
 out_unlock:
-	zpci_report_status(zdev, pdev, "recovery", status_str);
+	zpci_report_create(pdev, buf, size, "recovery", status_str);
 	device_unlock(&pdev->dev);
 
 	return ers_res;
@@ -334,6 +335,7 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 	struct zpci_dev *zdev = get_zdev_by_fid(ccdf->fid);
 	struct pci_dev *pdev = NULL;
 	pci_ers_result_t ers_res;
+	char report_buf[512] = {};
 	u32 fh = 0;
 	int rc;
 
@@ -362,7 +364,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 	__zpci_event_print_error(pdev, ccdf);
 
 	if (!pdev) {
-		zpci_report_status(zdev, NULL, "error event", "no pdev bound");
+		zpci_report_create(NULL, report_buf, sizeof(report_buf),
+				   "error event", "no pdev bound");
 		goto no_pdev;
 	}
 
@@ -376,7 +379,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 		zpci_event_io_failure(pdev, pci_channel_io_perm_failure, ccdf);
 		break;
 	default: /* PCI function left in the error state attempt to recover */
-		ers_res = zpci_event_attempt_error_recovery(pdev, ccdf);
+		ers_res = zpci_event_attempt_error_recovery(pdev, ccdf,
+				report_buf, sizeof(report_buf));
 		if (ers_res != PCI_ERS_RESULT_RECOVERED)
 			zpci_event_io_failure(pdev, pci_channel_io_perm_failure, ccdf);
 		break;
@@ -384,6 +388,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 	pci_dev_put(pdev);
 no_pdev:
 	mutex_unlock(&zdev->state_lock);
+	if (report_buf[0])
+		zpci_report_status(zdev, report_buf, strlen(report_buf));
 	zpci_zdev_put(zdev);
 }
 
diff --git a/arch/s390/pci/pci_report.c b/arch/s390/pci/pci_report.c
index 72ecabf7003c..761a2b80ce50 100644
--- a/arch/s390/pci/pci_report.c
+++ b/arch/s390/pci/pci_report.c
@@ -100,12 +100,23 @@ static ssize_t zpci_report_pdev(struct pci_dev *pdev, char *buf, size_t size)
 	return buf - start;
 }
 
+void zpci_report_create(struct pci_dev *pdev, char *buf, size_t size,
+			const char *operation, const char *status)
+{
+	char *start = buf;
+	char *end = buf + size;
+
+	start += scnprintf(start, end - start, "report: %s\n", operation);
+	start += scnprintf(start, end - start, "status: %s\n", status);
+	if (pdev)
+		zpci_report_pdev(pdev, start, end - start);
+}
+
 /**
  * zpci_report_status - Report the status of operations on a PCI device
- * @zdev:	The zPCI device for which to report status
- * @pdev:	The PCI device associated with the zdev if any, NULL otherwise
- * @operation:	A string representing the operation reported
- * @status:	A string representing the status of the operation
+ * @zdev:		The zPCI device for which to report status
+ * @report_data:	Prepared report text, e.g. operation, status and pdev info
+ * @report_data_size:	Number of bytes in @report_data to send
  *
  * This function creates a human readable report about an operation such as
  * PCI device recovery and forwards this to the platform using the SCLP Write
@@ -117,30 +128,29 @@ static ssize_t zpci_report_pdev(struct pci_dev *pdev, char *buf, size_t size)
  *
  * Return: 0 on success an error code < 0 otherwise.
  */
-int zpci_report_status(struct zpci_dev *zdev, struct pci_dev *pdev,
-		       const char *operation, const char *status)
+int zpci_report_status(struct zpci_dev *zdev, const char *report_data,
+		       size_t report_data_size)
 {
 	struct zpci_report_error *report;
 	char *buf, *end;
 	int ret;
 
-	if (!zdev)
-		return -ENODEV;
-
 	/* Protected virtualization hosts get nothing from us */
 	if (prot_virt_guest)
 		return -ENODATA;
 
+	if (report_data_size > ZPCI_REPORT_DATA_SIZE)
+		return -EINVAL;
+
 	report = (void *)get_zeroed_page(GFP_KERNEL);
 	if (!report)
 		return -ENOMEM;
 
 	buf = report->data.log_data;
 	end = report->data.log_data + ZPCI_REPORT_DATA_SIZE;
-	buf += scnprintf(buf, end - buf, "report: %s\n", operation);
-	buf += scnprintf(buf, end - buf, "status: %s\n", status);
-	if (pdev)
-		buf += zpci_report_pdev(pdev, buf, end - buf);
+
+	memcpy(buf, report_data, report_data_size);
+	buf += report_data_size;
 	ret = debug_dump(pci_debug_msg_id, &debug_log_view, buf, end - buf, true);
 	if (ret < 0)
 		pr_err("Reading PCI debug messages failed with code %d\n", ret);
@@ -153,7 +163,7 @@ int zpci_report_status(struct zpci_dev *zdev, struct pci_dev *pdev,
 	report->data.timestamp = ktime_get_clocktai_seconds();
 	report->data.err_log_id = ZPCI_ERR_LOG_ID_KERNEL_REPORT;
 
-	ret = sclp_pci_report(&report->header, zdev->fh, zdev->fid);
+	ret = sclp_pci_report(&report->header, zdev_fh(zdev), zdev->fid);
 	if (ret)
 		pr_err("Reporting PCI status failed with code %d\n", ret);
 	else
diff --git a/arch/s390/pci/pci_report.h b/arch/s390/pci/pci_report.h
index dd7b0b05001c..ca58754ff23f 100644
--- a/arch/s390/pci/pci_report.h
+++ b/arch/s390/pci/pci_report.h
@@ -12,7 +12,9 @@
 
 struct zpci_dev;
 
-int zpci_report_status(struct zpci_dev *zdev, struct pci_dev *pdev,
+void zpci_report_create(struct pci_dev *pdev, char *buf, size_t size,
 		       const char *operation, const char *status);
+int zpci_report_status(struct zpci_dev *zdev, const char *report_data,
+		       size_t report_data_size);
 
 #endif /* __S390_PCI_REPORT_H */
-- 
2.43.0

