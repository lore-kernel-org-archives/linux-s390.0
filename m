Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875997;
	b=gOg/ivf5HldCABgpBnlV2yix9FtgFKVqY8nXmWq66/1QU5TR1kCM5+C6vMDJ+xgllPPA
	 0QiSN0IYCXvwCWVOpP8zywCTPpYqbmlxlTJwcTMRXw8Nlv7veiaJa1UBCYFjjGi38BPrk
	 OP6O9Sy+80UE7mY4QCbqB7DQBE5oUmQLLQRDhjJu41kuGE1Jrn95omSlrHoooJ0E0QqSc
	 G3BWippcrP+wWMgGN4ndP/aaVaOWK40UFCewfBygyfGHGSfuWNmD+aqQbllKR7vTbsWjO
	 eyx71fft5LBEnYDo28NNsBwCoztn4u/NkKKOQH9jTN0NgD2bNYVvIb+2knM9fSrqAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JYWS0zVZsmwDpUuXvjEFhAOhat0Sr/pp8bfO9GJngso=;
	b=YwjjQYyS1hzSFw4f5QkUpEopN+GwpN60COtPfTyf0TPM5BWbDJzMrBX+glVMvsHkdu6k
	 U0OVVRke0sVi2PAiMDiWv2UQeDu2dFQ471Ajg2f1EnJEeEmB0PNfmd+z0Wr/R4b6bl8rx
	 Y7vXMQDnIPK67yJ0PERIGrAKTzt9z2GiHNfuMjHTGKea1OcBXv67IHd3Z0ngPSZcebmQd
	 SZ1DQQG7akpzNhuxVh3yAuWZgZr1Ov03dmPEdbAkCzPHTC3wWJAiZfdfaog1BxClMg7Mo
	 Y92jARsSNWW/8230oyTWM3wwTUmlbMX6crT4sT1K8DatDNiR9s4j+30+d9+mdJHge2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bZFidyEM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C65B606DA4C
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C65B606DA4C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bZFidyEM
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUEuU2096839
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JYWS0zVZsmwDpUuXv
	jEFhAOhat0Sr/pp8bfO9GJngso=; b=bZFidyEMhUyRjOzxHN9GpF5wBkSdeGz+F
	j6F8JSxkFPl+yX/hKhsDun4tuW+Ds3VHODfINfnEXG4Hv3RX4gUYdoG423hp1W8d
	g5iGeyiyqxaxPYJhZc0r+H25FzpqDz88LpCJew2EE9svFVDJR4gpcaKdi/UJcVnY
	DLOqtxdBHIeM8h2f8HbgTp3G3u4xYx86RqtwA1RFOI3dInKzmjyGUf2ESvOPZJrp
	uwZarSjgs1F/tDyryUrdo5wjPuk+B3wU1EJupg6h7GZ9nWVOYzNBNXhu6l4Wbj8g
	DqlPlwaom0JZmA2tAwqtZrU8h3Jawws1gNUHBPfNwOp8MgTNwlzuQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp5225g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:55 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYPhB912331
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:54 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jwu9t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Mon, 21 Dec 2026 17:59:54 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLHxrDI29098676
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:59:53 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 13FE85805A;
	Mon, 21 Dec 2026 17:59:53 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 03EA858054;
	Mon, 21 Dec 2026 17:59:52 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.247.60])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:59:51 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com
Subject: [PATCH v1 1/4] s390/pci: Remove zpci_report_error() as it is unused
Date: Mon, 21 Dec 2026 09:59:45 -0800
Message-ID: <20261221175948.925-2-alifm@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX7DWhjB0L0u8j
 kVp4Dw77OP+b13KvY4/6fNmZmsVOsYmIduSskuFN2cdxMSveWBRZ3X42/o5Gvo9lnXgtXGIKPEG
 CWHp5AwRbeVrhXd140UQ/01GTBvSQgo=
X-Proofpoint-GUID: odCPGcUBaquS-RjFea5774r5jTc3wU1L
X-Proofpoint-ORIG-GUID: odCPGcUBaquS-RjFea5774r5jTc3wU1L
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b29691b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=OVIFAn8y039D_y-cghMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXyGI75rRK7dSi
 jdFloYAq3Cg+8AnpcduHvzxWNRRXobnsZ+iB9TMCg/ipiTBfhcZSuUhSa63Kiu2bItferzUPJUO
 NC02zNkdkkTcH+mdHGh8H6ANYmo236Vkuv4gwYqiUQ/ZXPG5AWppWzcP/vGWe2UsC8uluHI6Ggz
 97crnbyw7iRi2Pz7Un7cu9Saj/sj9ZsVsF9CzLn5sJcTel/HGzQjs1V0BplA3IYv5rAIV/v6+RC
 POLoK/E3uQFC6Kg0SomWWOebnif8Z0WVfqJqZO7k65m1hlJpMveKvochUXqFPtDLOBHFxCe5On5
 Q5rwEZx+LsuHy8QTSyGOVC9TS2IzxgXXxHDCAvtyxxZsErWRV2iDW/F4/72b/SNWiPz875AEzWe
 IV8/5fmbNtleGfKhyRhpoupKGFjm1+Ntd8IfRz31L241HWWGaYLePxqTbey/Z5ZHKp1S9FRcZRT
 ExPuEvyl+jFOTvhZlzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

From: Benjamin Block <bblock@linux.ibm.com>

There is no user remaining in the kernel, so remove the function and
its definition.

Signed-off-by: Benjamin Block <bblock@linux.ibm.com>
Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
---
 arch/s390/include/asm/pci.h | 1 -
 arch/s390/pci/pci.c         | 9 ---------
 2 files changed, 10 deletions(-)

diff --git a/arch/s390/include/asm/pci.h b/arch/s390/include/asm/pci.h
index 88a125b92bdd..1ae90020d97b 100644
--- a/arch/s390/include/asm/pci.h
+++ b/arch/s390/include/asm/pci.h
@@ -359,7 +359,6 @@ void zpci_debug_init_device(struct zpci_dev *, const char *);
 void zpci_debug_exit_device(struct zpci_dev *);
 
 /* Error handling */
-int zpci_report_error(struct pci_dev *, struct zpci_report_error_header *);
 int zpci_clear_error_state(struct zpci_dev *zdev);
 int zpci_reset_load_store_blocked(struct zpci_dev *zdev);
 void zpci_start_mediated_recovery(struct zpci_dev *zdev);
diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
index 1192fb167d3f..eef10dd1beed 100644
--- a/arch/s390/pci/pci.c
+++ b/arch/s390/pci/pci.c
@@ -1001,15 +1001,6 @@ void zpci_release_device(struct kref *kref)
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

