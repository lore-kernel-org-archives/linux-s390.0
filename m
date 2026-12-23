Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049726;
	b=c5Vv5ZH59sZuYNrkUrUGEWlQ/qTAlFn6wxxP/Aqi0GfvurtvO1Yip96emNP4A4lMLRwl
	 xEHE/fU8l63YHXiAt/adSpl3hszM+To//NZtfHbrICxBNajBENuUGELDXasfXHGMk/j/m
	 3d5FDI+gzeVHVCkGAplSNirPueGOPst9oCcGu5kMz69OJamsdc7TFbxgFXkmH/GPRn+Df
	 yN9sZZmEMkFeoN0xKgtqAhuvqvr8fsYjy1nnha9o6RDPiaYaTlvJePWA07g46nQGbiIXr
	 qIbQj4TcPnOIJZBxRwc0aC+gWJouZW00RLRt73ifO/4Yd0m24ybdf/aq/CBGpAqRXng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kai5UI/TrNQviVGJIceTbS6dRgb8IPIBEsNV35oqmkc=;
	b=VzKfLuP/IOW7wMjNDEVz6SigVJo/msR4jk5BVYRVG5dji3Yp1fUcXueyKMrQYc8saF8v
	 jBYYJ3cWaFiuLG9jHBjBlfKrE78UKul/6sFnP+66y6VoUh652DWU/l8cPAjikmxacpOB7
	 9S/9J+BiQu10iwO/8ZYGF1gIa/4Wd3NKO6iJtHEy3eLW0fj0vlMK/BfAVzm6r4NTArh6y
	 PHllzngPnqJw2S07Ton8y0D1egmaBwc2wgpvCGtn6dH1kMIPbNsNvi3/GDBkMs3okZFc4
	 IH4AvXs6NN+6KjsOGGZs3wX1Dmm2XaGeo3vx1gUD3xGbskwDoKzuhqaTry2H5RaTpoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QPXeirLW;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CA5606A31F;
	Wed, 23 Dec 2026 18:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QPXeirLW
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNG0H7p3959148;
	Wed, 23 Dec 2026 18:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=kai5UI/TrNQviVGJI
	ceTbS6dRgb8IPIBEsNV35oqmkc=; b=QPXeirLWUM29q3Ac4Gdv7EU2bChaQdLfn
	84rFtGUGuFW12IG2AW+PGB+hORZx4ESnbkrKrxdiAYad/HpL90Z9MO80e4QzUebv
	63iGiWIOUqDqsN8eQfIgycbN6fCo7gDWs/jVeJ9R6Og/d+d0UAOHm6cqB8l4RVPH
	vGJ248aevbNQeXSqg7gIX1uYuy4tGBdovhi0o6YnDEu+arhRZO+KEWsixztu9IsJ
	PYsYbvNdZo6EC/U/CDrmXb8t4UdriyxNKHQoN0EW8J5dj8MDm0KaPR03vg9hMigg
	iV5PQ7noHZDvLcjRGazqf8zy1vWlXcNmVrotmb6qLmwJQilClqsEg==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jqeefqrta-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 18:15:25 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFp6a54007183;
	Wed, 23 Dec 2026 18:15:24 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19msm6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 18:15:24 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNIFNKF11469550
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 18:15:23 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7230C58063;
	Wed, 23 Dec 2026 18:15:23 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A3F035805E;
	Wed, 23 Dec 2026 18:15:22 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.250.97])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 18:15:22 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v2 2/4] s390/pci: Restore device I/O state to normal after slot reset
Date: Wed, 23 Dec 2026 10:15:18 -0800
Message-ID: <20261223181520.839-3-alifm@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=d9NgWhjE c=1 sm=1 tr=0 ts=6b2c0fbd cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=ZW5hAHV_FlgaGZeSHy0A:9
X-Proofpoint-ORIG-GUID: lY4SYAgu8-Be50UJiz6nV7jimhbpKg5T
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX5OCSZEo3Anlh
 GCt9kWbT78X9C/xFVI0Lw4fkJO8ifl+n4yjL00VCPCc9SJeDKODEPGsLpdeQ9ktXzqYod1f8hOT
 rdOviMsj737OTEqbQFefxXk39Adg0G/JyyAtRdaXU63Ln4fBR54/q6+TEhqkk4FG0C0TEM8YlxC
 XlhGF1X8ieK1Cm6VmJwrv4UVzwn7bv/R1nlYp3UjOW3ajkmxmCClp8NyZGQK9p5ajlefeyBe1aF
 RYwy/cfAwUylIDQh/UDf8zP8fPWU4OKwjkHcVVYqBaYEOH9E5BdsSQfn4Ftw8GOQEDxuzrzx2Mq
 rfgcA2QU/Rry2NG6i/bOYcs2HCdJcIxBAICfYX/zVUBGdE+/TW2I7UODSD9ZB0YlOBd34BLXP6T
 Jc0kWE6YUqWX6N4uVV+o+OWAGzjMCxxw0E3iLN0io+87Slaq+9Pc4QWIM0dVp7Cc9gmRmNulxrl
 hjegiKTNXUyJcO7jTTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2OSBTYWx0ZWRfX0BuvHC743dFe
 YL8nZW5nwtDZIj73UGsDoin62GAGpLCZfM06Xbvub8C1j3/0/8NwJOCgsm6qsWOoEDoBDETZpNK
 YW4vbj6fJjsWMkcsYmw12OhErgTc+gU=
X-Proofpoint-GUID: lY4SYAgu8-Be50UJiz6nV7jimhbpKg5T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230069

When resetting a PCI slot via reset_slot(), zpci_hot_reset_device()
performs the device reset. However, if the device previously encountered
an error and entered an error state (such as pci_channel_io_frozen), its
I/O state is not restored upon a successful reset.

Fixes: 9f240376d034 ("s390/pci: Store PCI error information for passthrough devices")
Cc: stable@vger.kernel.org
Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
---
 drivers/pci/hotplug/s390_pci_hpc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pci/hotplug/s390_pci_hpc.c b/drivers/pci/hotplug/s390_pci_hpc.c
index a55967082ef6..b0627623cea7 100644
--- a/drivers/pci/hotplug/s390_pci_hpc.c
+++ b/drivers/pci/hotplug/s390_pci_hpc.c
@@ -16,6 +16,7 @@
 #include <linux/pci_hotplug.h>
 #include <asm/pci_debug.h>
 #include <asm/sclp.h>
+#include "../pci.h"
 
 #define SLOT_NAME_SIZE	10
 
@@ -74,6 +75,7 @@ static int reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
 {
 	struct zpci_dev *zdev = container_of(hotplug_slot, struct zpci_dev,
 					     hotplug_slot);
+	struct pci_dev *pdev = NULL;
 	int rc = -EIO;
 
 	/*
@@ -94,6 +96,12 @@ static int reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
 	}
 
 	rc = zpci_hot_reset_device(zdev);
+	if (!rc) {
+		pdev = pci_get_slot(zdev->zbus->bus, zdev->devfn);
+		if (pdev)
+			pci_dev_set_io_state(pdev, pci_channel_io_normal);
+		pci_dev_put(pdev);
+	}
 out:
 	mutex_unlock(&zdev->state_lock);
 	return rc;
-- 
2.43.0

