Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875997;
	b=npugssGDrTUgy3kAIb7okOB1HGW1dbKMq4CDWE/axI22UPBDPz32As9+De7o8UkcDUU4
	 pJsNi97Th/dQqeV3p5mYlWJuosNPWaAIIe9Ca/l/jnwMDgLnpLruuqFg5FAQA55knJ2f2
	 /Rs8XZ5Ap45uo9qeSAa+PKOw9VNP7v6F9YjdA/J5TN/I/GAfIPxLi3vGQLkq9I2RJ7S4G
	 Nw9UzUBKnCOChC0YTpXrzBv2F7K+DjBqGAHRJ9qi3JUUGH+BTIMnHKigqOmOZDaTJP1xd
	 Ai0jZd4jCXV4shJcCHp4NY20IG6W3BNhP9bFTbMZ8/D9PgFJzIUzEHFu2hFROwFtnRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875997;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fjhmBR3LF7mqN1fTZBVBY74PEeUZ//VTfGwyeaC0QQc=;
	b=AV7oGRNT60afqRhK9HJ4KhaZDqksg0TEtuaNdSxnMjMmRVXmwLslb0Gx764ss9LQHMkR
	 p8PxTiUGDVMx8y90AxFYQw+uz7+lMKrRbQuClL3J7vw0UCRPIdml2Z9GVQzq93CPKGqBX
	 fRe/WVOQiHpK4E99+7xKgre736c/B0uarJ6ZRGhpynF7iSNCUDAxlF43SOS+UTdFj749q
	 hCSuiJ18RPBqWcvl+wWqM5yGKioQngYt7kk6X03ieOwo9g1PRSNJE+4e6Q1fH8x9HShNP
	 fdo7J1QSutL19d7+cQuO0exSji/O5kEfHyFmiYlZmOwaB1SRtbZM8Lj93EhgDG0NN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FobQXU9S;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 643F1606DA5A;
	Mon, 21 Dec 2026 17:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 643F1606DA5A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=FobQXU9S
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFUJEh709513;
	Mon, 21 Dec 2026 17:59:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=fjhmBR3LF7mqN1fTZ
	BVBY74PEeUZ//VTfGwyeaC0QQc=; b=FobQXU9SSvLwwcl4uAfuQUPA7Ka243ipb
	0UHopIqMvRvGdtf3MXwcTxG6GYjmbF1V6xj85gjp/erebOAg2FJ5EqeXB6ipyrWR
	NOMUzajF5q5pZ815fOkSboqcXw5OdRSxVtrqmL/wHOubhcuSNf6qmzy6bsr8O23u
	CV6d4+yCOcKzxl6YNeVBpPakkwlS32KDy+cqCbs69pOrq2VmT0dz5lQzyMPvyQil
	uJUAEFxH37+7I1KBlOXfsebqTWi9V9lgaM1an/vAzCPqmuBl2n2owO/24FJcDc/1
	zSEMKe8lMdAXGLus+HrBnJEcBo+BDaD6xgwptIm9OOoMahOmQFshw==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfq6th-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:59:56 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFYHBl911973;
	Mon, 21 Dec 2026 17:59:55 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jwu9x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 17:59:55 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BLHxsoA7930728
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 17:59:54 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6C9A258054;
	Mon, 21 Dec 2026 17:59:54 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 435EC5805C;
	Mon, 21 Dec 2026 17:59:53 +0000 (GMT)
Received: from IBM-D32RQW3.ibm.com (unknown [9.61.247.60])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 17:59:53 +0000 (GMT)
From: Farhan Ali <alifm@linux.ibm.com>
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        alifm@linux.ibm.com, mjrosato@linux.ibm.com, gbayer@linux.ibm.com,
        schnelle@linux.ibm.com, bblock@linux.ibm.com, stable@vger.kernel.org
Subject: [PATCH v1 2/4] s390/pci: Set PCI device state to normal on hot reset
Date: Mon, 21 Dec 2026 09:59:46 -0800
Message-ID: <20261221175948.925-3-alifm@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: DzTt0TMR7u11eYI79gNagiFMJ_4BMbI6
X-Proofpoint-GUID: DzTt0TMR7u11eYI79gNagiFMJ_4BMbI6
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b29691c cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=flXC61SSCJr4I7M8Ig8A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX9vQIIoBaDc6O
 iG1IB6/m4rzkg70HQpR2XOa3FE1/MOxMSxRNulkqXYjC5w3v5Pd2KMKV/iAIkn/ua2HSMOZK5QX
 DDdJ5Uv+OT0ujobbjArNuu789vqHATk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX2HCBCPS2gBCd
 KyCwdzivgMPmr1Mrj5JlFQdBkJ5mAXDDbDdLJSJb86zqu1FThYEafTCed13o+A/XyI1Y7HAElRn
 sdBbDb37bKpbXjMcxSbqGXcQG7XV4b3b9s+W1pdewL8QXHp5dj4hHu7UvrkexFXElhwrIpJzy0J
 kyOcgjpFdDxvi+cT8aVJ595KDhiStRR+9nSyzY019mqjARM2G8z5vR5fYd3xb7uD+eqqIBkrS/R
 IuPCu61wB2IEl3NwfpaRe9BCw6SV+35r3DNkdxL2zx/cA3mOuVeju9u6T9cDoFbRSD/bwcIUHdB
 z2o/r3gNEVGhh4wFGe410OngHgPzd+MugHFmh5aUvRV+93wZgQg7hGws3KSgFuC7RPxpPjECFyf
 Adrp3e7z7czPTfqPyZoghLHvbM/FkoygH4Jxge5EgkqmZmjQSlwOc5QPnCaMe//OCvU6OZaNtsa
 l1XOZMdPZsubT9PsD5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1011
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210041

After a successful hot reset the zPCI function is back in a normal
state, but the pdev's error_state was only reset by some callers.
Do it in zpci_hot_reset_device() so every caller gets the same result,
and drop the now redundant assignment in zpci_event_do_reset().

Fixes: 9f240376d034 ("s390/pci: Store PCI error information for passthrough devices")
Cc: stable@vger.kernel.org
Reviewed-by: Niklas Schnelle <schnelle@linux.ibm.com>
Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
---
 arch/s390/pci/pci.c       | 7 +++++++
 arch/s390/pci/pci_event.c | 1 -
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
index eef10dd1beed..283eac13740b 100644
--- a/arch/s390/pci/pci.c
+++ b/arch/s390/pci/pci.c
@@ -785,6 +785,7 @@ EXPORT_SYMBOL_GPL(zpci_disable_device);
  */
 int zpci_hot_reset_device(struct zpci_dev *zdev)
 {
+	struct pci_dev *pdev;
 	int rc;
 
 	lockdep_assert_held(&zdev->state_lock);
@@ -804,6 +805,12 @@ int zpci_hot_reset_device(struct zpci_dev *zdev)
 	}
 
 	rc = zpci_reenable_device(zdev);
+	if (!rc) {
+		pdev = pci_get_slot(zdev->zbus->bus, zdev->devfn);
+		if (pdev)
+			pdev->error_state = pci_channel_io_normal;
+		pci_dev_put(pdev);
+	}
 
 	return rc;
 }
diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
index d6af4015223e..44c4daa71fbb 100644
--- a/arch/s390/pci/pci_event.c
+++ b/arch/s390/pci/pci_event.c
@@ -185,7 +185,6 @@ static pci_ers_result_t zpci_event_do_reset(struct pci_dev *pdev,
 		pr_err("%s: The reset request failed\n", pci_name(pdev));
 		return ers_res;
 	}
-	pdev->error_state = pci_channel_io_normal;
 
 	if (driver->err_handler->slot_reset)
 		ers_res = driver->err_handler->slot_reset(pdev);
-- 
2.43.0

