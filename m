Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049725;
	b=jiiatMkOd9oidYIGvF7rZ3npQMm1NEP45Y44WfzXlN70ygoMxKg8JdTasyev3vACNQ7W
	 toKBAjXZpPBgjWCc3ZCyu6ghMXKm9CeBplv6CC/XMVV5zRKh2KMpRxreuX9oXdPbn7Jri
	 rYqkZ+LTVtUGaL1fLbXggz5aOlDiHoDGMXnCPb5xuOCFn6pHd9hJXsJmewSV9sSUVwRRI
	 Jj6web4LyT+VbPszet1yE2hoQxHJMxTtn4Dc+JAB1tWq9PNXRpTuVvJ8m972hlosVpX93
	 AMtXpx9X7gi88H5J+2Pxk7ZzudousecyWGmyhRsQB7BCf+bfrEG4XPjKtkY9pvs57Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049725;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sxwOnWay9WWlsRcoptieNGBjOrUuExoHcw7WGTR1U18=;
	b=Q7/s6BCv1dbK/xl2Sn9X/B2S3WGBB5hZrXK7PgsoQ+kjXLVFHgoJ5xZL6x601jDTR8cz
	 epZewE7vAd4G+ocDXb3LMg3oW9+gKKw7+gTTZYCnp69TIJw5ZZIa/QM48SOsX8Z9rBbWN
	 +WTJ654wHvXfZRqXABoZF/Zr/7kMfPQCFkS6FXg7kH+eveq1AecHJAun2tHj5UphBy5ov
	 8CYSFDKMHH71Y44fUONWCiv4wWPHo4chW6oMHxKovy73dPAvO45Z6q3BjOz11paUBf0Hs
	 i3TpaMGfv4SCmTdjdLpzA6KC4iJZb0wRRFndF00ZxRSBy2921feTohybe2D28LzW3IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MZYnwjW1;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA28606A337
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA28606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=MZYnwjW1
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNG0DRb4103005
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=sxwOnWay9WWlsRcop
	tieNGBjOrUuExoHcw7WGTR1U18=; b=MZYnwjW1cfHNHr37kBXoU5TN9Fm1IVPbk
	2WRWELdpny7RzW4K9YJ61qJe6d7xDcJFWEU6I9wiXroS0M4pGvmobPK38CgnDZrZ
	c1jiUkRFN2SfQXM+xLG7jfem9GpojrVwuok8PiEBe0DYe0Gj5jz1fiW0CoYWYf77
	0Q68nmS5ZztAUmvB0VA1GbBnaozvcBrcBk3ElgDNTqWF1A8qBpA3K9XURHOFuHxC
	y0T+ZuUys/WT/IQhpXFN5PFawhOPZM1u25gX26Fs52SkswzcEFiZLROJOqUg7RMT
	tmpx83eZpmus6nyZxaH8dIJxAW8ruk7mcorTKMn10hnFgL8PZsR+Q==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5bgt2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:24 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFp7HR1387604
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:23 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jr40vjr2v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:15:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNIFMFG57082180
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 18:15:22 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 817175805A;
	Wed, 23 Dec 2026 18:15:22 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C353358056;
	Wed, 23 Dec 2026 18:15:21 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.250.97])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 18:15:21 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v2 1/4] s390/pci: Remove zpci_report_error() as it is unused
Date: Wed, 23 Dec 2026 10:15:17 -0800
Message-ID: <20261223181520.839-2-alifm@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX69dGN79thNmF
 uUrNbdZ95K/hwpPdzPA4awNYbtdZBAOwLapmVSicKblOJjzGloNkbHJYvVuyxtAndAGSE87BVxF
 pXokDdxjhz1XpRN4KDeYe94pDwOJjWE=
X-Proofpoint-GUID: piSwmUQHEnGNsHt695rq5PE0484y5SnK
X-Proofpoint-ORIG-GUID: piSwmUQHEnGNsHt695rq5PE0484y5SnK
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b2c0fbc cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=OVIFAn8y039D_y-cghMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX/Mbv2zFhErqF
 TufhckREqhjeqGw+xlHcRUH2/xTfB1p6TR0J+9qr0PdmfcU5FCIs8adZazU+l3zNu68yBQIp8RP
 Fs3cAJjmMExr8z3FAYJ1SSHGq0Vwi8XZ2YzMrWU6R4iXSfl3h2RTub+WF1wmeL+1vtPce+6OyM6
 C903zifubauUVFgTHwezuw0rKg9skqP98Ok8+vhpt5GU1h/s0HKTU9Te1TQPnw5QODfF4TGUxZr
 vgx09dFeL5DwYEVumMOINT4ksr3+8HiaIefeOG0ZmQR4CDgaOgCVUSd7Hati+ly1tMGfjo1L3UE
 8vkk+RaYstX0PF806ZJFsST8AKWy1hqNPlzi5CaeSUTky2Cg1Dxs5+68D16DE93q5/rwcBSBUPt
 V4zPvbaJcTHahjrrQGXTgvqR1LQINcwekC+lIBC6BQ3WAReVjCLXshogKUv6Xwu0HQgGsEf4HUL
 I3OYI9OGf6XAY6UmvoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069

From: Benjamin Block <bblock@linux.ibm.com>

There is no user remaining in the kernel, so remove the function and
its definition.

Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Benjamin Block <bblock@linux.ibm.com>
Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
---
 arch/s390/include/asm/pci.h | 1 -
 arch/s390/pci/pci.c         | 9 ---------
 2 files changed, 10 deletions(-)

diff --git a/arch/s390/include/asm/pci.h b/arch/s390/include/asm/pci.h
index 6d3c1b8ac75b..12997a06973f 100644
--- a/arch/s390/include/asm/pci.h
+++ b/arch/s390/include/asm/pci.h
@@ -363,7 +363,6 @@ void zpci_debug_init_device(struct zpci_dev *, const char *);
 void zpci_debug_exit_device(struct zpci_dev *);
 
 /* Error handling */
-int zpci_report_error(struct pci_dev *, struct zpci_report_error_header *);
 int zpci_clear_error_state(struct zpci_dev *zdev);
 int zpci_reset_load_store_blocked(struct zpci_dev *zdev);
 void zpci_start_mediated_recovery(struct zpci_dev *zdev);
diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
index 0d799df1e533..06241fd9a475 100644
--- a/arch/s390/pci/pci.c
+++ b/arch/s390/pci/pci.c
@@ -1070,15 +1070,6 @@ void zpci_release_device(struct kref *kref)
 	kfree_rcu(zdev, rcu);
 }
 
-int zpci_report_error(struct pci_dev *pdev,
-		      struct zpci_report_error_header *report)
-{
-	struct zpci_dev *zdev = to_zpci(pdev);
-
-	return sclp_pci_report(report, zdev->fh, zdev->fid);
-}
-EXPORT_SYMBOL(zpci_report_error);
-
 /**
  * zpci_clear_error_state() - Clears the zPCI error state of the device
  * @zdev: The zdev for which the zPCI error state should be reset
-- 
2.43.0

