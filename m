Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049729;
	b=QR4/jAPwVHztM1FqicDxOyLEtYySjugQRqqiUQGa2NchlcF5gXMmU+el3Q1ZKYCkkazJ
	 VxOLqBGoZ4NvPgQzvUwo4VjP8Orx61lkhrMLrCPbQsOzeKG+/XrB5EBzEip/2gV5XH+EV
	 9nS4oAEl7hB2DC3nZyWLkeadN4dqOIicoXTrmiN2fDyv6xRZh/XXw6MVnIyo2aSrwRp/7
	 DIZPV1LcPpo7oDavI0DwQHlhFZh2HMnqyVKbPMpWSaTfZuyfUagKNnJb0LR/dFaDlPPbQ
	 bHnp7GZsMGoXg1mIKzR5lLkdqgs7qpJpP06f9cIa8nXswAXscGWXZzavQm2WKbeINWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049729;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G4NN7+5t/oGFRPjNjPDGjrADz4Z/NqscBbL1YJ0hFFY=;
	b=VdnjIwKGwgXQHVnJzaRzZuXDv5akI7HQZmMpuOjCX8r6I3fQ0WyXW8bBXaOBufsIb2W5
	 FO4MVixGiTl/HnMGDdg/tpmdfO0kCANMEgMb3Ex29w1SdJgkyTvlSCAKhRzQyuOiUI2Td
	 9seyyKs33rRhT7tvRKSwEYSEbMQqFpZ16m6QdkKMrJA4MY7LHSzU8LOV+WqByRH5t3/SU
	 YGBsoxjb0qkKHgucIyqv9fQyfZFdAqQ8UfOjsiPh432hEIaVHx/DsXUJ3iIB7YCssGlMf
	 42H81TaPD1ByZCSO5r+g3IoBHi9QOxFmpPkrEYje6/jSecKNoY0AQLgewYD5jAiQKeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mNhUPYar;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E33606A338
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E33606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mNhUPYar
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNG0DjG4103027
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=G4NN7+5t/oGFRPjNj
	PDGjrADz4Z/NqscBbL1YJ0hFFY=; b=mNhUPYarA9xZFJQkQ63cm3151xj+ZMn/J
	ZysfQtBjjqQjlmJOwVMbMkHiVB2Eda0Usd3GoQIKDPddBQeoQRffMFJ0yHm4gh/c
	9aIblSjhL8sU8/q3TzTlVbO+uMnziz4hmoIbzyuBRguqE+Hxgtnh5wyFuslGlt9U
	QcjKq5WxRvZTLFNF3SZg0Yz7rsSf5xUwAccy6/+Lu6xIEWwhEZfT8++ntm8ggVFG
	4PfrNJxbOtiWEiIFECoZOshxX2qVUz2Nsgzlk5JuVCUnHupKXNzY1MKOH9ieUwKD
	ePam8+V/S1nJrHusl3sa6aTSJdBT+DBocUEfHdEJKzzd0dqaO5mug==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5bgtg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:27 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpR5Z1757002
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:27 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jrctgh96h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:27 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNIEU0927853446
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 18:14:31 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4029758056;
	Wed, 23 Dec 2026 18:15:25 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 827AD58062;
	Wed, 23 Dec 2026 18:15:24 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.250.97])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 18:15:24 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v2 4/4] s390/pci: Report zPCI status without holding device and state locks
Date: Wed, 23 Dec 2026 10:15:20 -0800
Message-ID: <20261223181520.839-5-alifm@linux.ibm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223181520.839-1-alifm@linux.ibm.com>
References: <20261223181520.839-1-alifm@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX4ZdeCte3aBu7
 N2BP8LMuFsbCACYIVfG+MBk7sSz2MZMcdGqZafrrb5unwA4Ke5gK0sC9ZfYZnRTsuiVWaKSMVCe
 ubaT63ukqXctXeUt1fDX8UsH2IAzt10=
X-Proofpoint-GUID: PxO2NtiCKaqacYd5Xyxu7mvflQuSHMBg
X-Proofpoint-ORIG-GUID: PxO2NtiCKaqacYd5Xyxu7mvflQuSHMBg
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2c0fbf cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=5OqhC0JGghqqU0EnafUA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX9HPqJIUtVI3k
 K6/hgVdOKJrCpb4rb9SBkFv+dY1Cy3PHDRjAEQtSjxYc5JozGr12BjZlug/YwBNIOYJ/PrTSoy8
 B/B9JS5KnoFVi7oD+eBmqFiqHkiv9hlKKm8Te1P46ldJNntoqxEv9iyLKkiVsmtnAotHiod/NAm
 HhBphqVhtVPdnFFKk7vJKDXxJHz425BI/KEIejV3Y1aIJNWGxmnerWwFyacy6lMdzLOstDi82bQ
 InJHy561K3Gp8IPuiTzIF2ajoyq0auI7bcpCkNIEAWTTpN1nMxxhX5KH/9u1gdRM+i1dzWi2JeD
 mi+tzty6pwYrrZrnJIp9GrT0LkACPxyON9qhtdmSRUTe+svT+U3036zhUNzRJ80wxbOwwClbJtq
 /NFf5eD0popgbrYyUErqsl0GF5HwCRb5pMbrLTMmNvNLBEbACKT2UMdh+CzeFb2ZX7q8sy2020+
 PC1t/mw71awcMaceTBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069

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

Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
---
 arch/s390/pci/pci_event.c  | 16 +++++++++++-----
 arch/s390/pci/pci_report.c | 33 +++++++++++++++++++++++----------
 arch/s390/pci/pci_report.h |  4 +++-
 3 files changed, 37 insertions(+), 16 deletions(-)

diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
index 08526d6b0e97..64ad9eafadf8 100644
--- a/arch/s390/pci/pci_event.c
+++ b/arch/s390/pci/pci_event.c
@@ -209,10 +209,11 @@ static pci_ers_result_t zpci_event_do_reset(struct pci_dev *pdev,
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
@@ -298,7 +299,7 @@ static pci_ers_result_t zpci_event_attempt_error_recovery(struct pci_dev *pdev,
 		driver->err_handler->resume(pdev);
 	pci_uevent_ers(pdev, PCI_ERS_RESULT_RECOVERED);
 out_unlock:
-	zpci_report_status(zdev, pdev, "recovery", status_str);
+	zpci_report_create(pdev, buf, size, "recovery", status_str);
 	device_unlock(&pdev->dev);
 
 	return ers_res;
@@ -335,6 +336,7 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 	struct zpci_dev *zdev = get_zdev_by_fid(ccdf->fid);
 	struct pci_dev *pdev = NULL;
 	pci_ers_result_t ers_res;
+	char report_buf[512] = {};
 	u32 fh = 0;
 	int rc;
 
@@ -363,7 +365,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 	__zpci_event_print_error(pdev, ccdf);
 
 	if (!pdev) {
-		zpci_report_status(zdev, NULL, "error event", "no pdev bound");
+		zpci_report_create(NULL, report_buf, sizeof(report_buf),
+				   "error event", "no pdev bound");
 		goto no_pdev;
 	}
 
@@ -377,7 +380,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 		zpci_event_io_failure(pdev, pci_channel_io_perm_failure, ccdf);
 		break;
 	default: /* PCI function left in the error state attempt to recover */
-		ers_res = zpci_event_attempt_error_recovery(pdev, ccdf);
+		ers_res = zpci_event_attempt_error_recovery(pdev, ccdf,
+				report_buf, sizeof(report_buf));
 		if (ers_res != PCI_ERS_RESULT_RECOVERED)
 			zpci_event_io_failure(pdev, pci_channel_io_perm_failure, ccdf);
 		break;
@@ -385,6 +389,8 @@ static void __zpci_event_error(struct zpci_ccdf_err *ccdf)
 	pci_dev_put(pdev);
 no_pdev:
 	mutex_unlock(&zdev->state_lock);
+	if (report_buf[0])
+		zpci_report_status(zdev, report_buf, strlen(report_buf));
 	zpci_zdev_put(zdev);
 }
 
diff --git a/arch/s390/pci/pci_report.c b/arch/s390/pci/pci_report.c
index a199a2ea535c..cb1d216b34f0 100644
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
@@ -117,8 +128,8 @@ static ssize_t zpci_report_pdev(struct pci_dev *pdev, char *buf, size_t size)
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
@@ -131,16 +142,18 @@ int zpci_report_status(struct zpci_dev *zdev, struct pci_dev *pdev,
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

