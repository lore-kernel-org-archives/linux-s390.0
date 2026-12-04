Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393702;
	b=Ba+DbK7yooFg0uEyIVti3KfV5TwmruiOWZpyisnmB/EOrZ7pKeOdBou0ySSD/fvX6AdR
	 GLggHPo6KlCQoUPipSVvtPV+nthPPICAQpe6H6+620lYxNm6ZaH/XylKvRLMjTx2uGWiE
	 OBzSy57JndZ8YBi/AUK3d/4XKn8pk703tBQsGMI12Ij1bTuBmLMrshJ+KF1ancY3wS0ce
	 obW2+PBih08tufIt3Xr0lCBupga1ho8RrtA8l+/hxdXMqrHYFg1P4103AZwitlVmtV8pE
	 uXiJtY1HARsEeWY0Sqlgfd7gX4CKRjvgE3w1SB9HfY913mUaYRrwM0E8YZQ310ANhcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=31FB9rJ4JEXkuLkqBG/NInqnnYC3o4Nqap/qj2vcbTE=;
	b=O7SBhkBkVzK1fOElt0BoNPC4WS4xRIrN5+ognpdZXEUypzzYb+2K2TAzni8wtcC2y9Ot
	 OLPq4nBZ8e9xKxxTZ74EhnzhKW2dAV9WuRv0pdoXApDITdITVRJ4T4YHjQOhsA6eMiOg6
	 Co0IdW2re7yCF3sVUCdDePjioNkctglvK0rRXcztrezFPo3N7+Rchv21jQUxW0J7hQrrO
	 gONr5iBMwIpjpm4tTa9geKsdqEYq4nW5EUjdvWcXpOx0T2mAaAKkaMq0per0i4sG2asBb
	 E46QodzPiVn+waKGJVwicFi79SaxL20JXcBiaHDnVLU+Zonqy6GuZfx3UmqAWZHN4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yj2KYuHW;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8698606A335;
	Fri,  4 Dec 2026 14:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8698606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Yj2KYuHW
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYgZe727528;
	Fri, 4 Dec 2026 14:14:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=31FB9r
	J4JEXkuLkqBG/NInqnnYC3o4Nqap/qj2vcbTE=; b=Yj2KYuHWe6uZXWpIbkH65o
	44IRm+clgs6ulx4EoWqsZda+Gk2Q88HP0D2wrj+5IxHwsqO6uTN4mDoEaoGudZM5
	Xgkm8cw65V5gUOKPgvi1Z0DYdHN3BADgmQL/Ru2OVnkY4UBVIyhErN3nrjLiYxmE
	KUg4xIamdUjKwd9Er1oDG+k55pE24YS/H5i9jtllahUSukgbq6s5hrPYFfHo6yUS
	5Kz4pw71GBvR8CgSarykOOLOQow36tTQHqj/iaeclB3OAsHxO8+I3Y3p6SWqG9lK
	3BYMa6DQeEknWTv1T3kSdm6q7wYhEirD7fPzw79hlWOhrjwFKS/TlbfV/vQna7dA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqght39s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:39 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJKxm1297646;
	Fri, 4 Dec 2026 14:14:38 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajskb39-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:38 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4EEbOL33751518
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:14:37 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8749758056;
	Fri,  4 Dec 2026 14:14:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 79D0358061;
	Fri,  4 Dec 2026 14:14:33 +0000 (GMT)
Received: from [127.0.1.1] (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 14:14:33 +0000 (GMT)
From: Niklas Schnelle <schnelle@linux.ibm.com>
Date: Fri, 04 Dec 2026 15:14:04 +0100
Subject: [PATCH v6 3/4] PCI: Fix isolated PCI function probing with ARI and
 SR-IOV
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ari_no_bus_dev-v6-3-855e75237600@linux.ibm.com>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
In-Reply-To: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
To: Bjorn Helgaas <bhelgaas@google.com>, Huacai Chen <chenhuacai@kernel.org>,
        Jan Kiszka <jan.kiszka@siemens.com>, Rob Herring <robh@kernel.org>
Cc: Juergen Gross <jgross@suse.com>, Ajay Kaher <ajay.kaher@broadcom.com>,
        Alexey Makhalov <alexey.makhalov@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Thomas Gleixner <tglx@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bibo Mao <maobibo@loongson.cn>,
        linux-s390 <linux-s390@vger.kernel.org>, loongarch@lists.linux.dev,
        Farhan Ali <alifm@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Tianrui Zhao <zhaotianrui@loongson.cn>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerd Bayer <gbayer@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-pci@vger.kernel.org, virtualization@lists.linux.dev,
        x86@kernel.org, Niklas Schnelle <schnelle@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4519;
 i=schnelle@linux.ibm.com; h=from:subject:message-id;
 bh=H4nRbX1O3LRxgjnajrlW30f9Ej/+LwdANhiqxaEs8Aw=;
 b=owGbwMvMwCX2Wz534YHOJ2GMp9WSGLKFTu32tl++8La9Vssel4uh83qZtmb1pRfslz8kECK0e
 cZ1V9/zHaUsDGJcDLJiiiyLupz91hVMMd0T1N8BM4eVCWQIAxenAEzkTywjw+TKuvjFjwU3bOPY
 ohn/5PS/tfs2M5iVFd2PzJ743a55PxMjw+/+zyqZrr0Lq3VNEk8tiT7gJ/BwT5B46v/cmRt7r4R
 0cwIA
X-Developer-Key: i=schnelle@linux.ibm.com; a=openpgp;
 fpr=9DB000B2D2752030A5F72DDCAFE43F15E8C26090
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12cacf cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=xQt-ozE33I5jh3pJhX8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX5x7/UWpJOt6d
 V7m5PzPVlJAqn2jyXBnV/ay9aF6GAl03R1KclT6oWN4DlmL6TxxuTjlRh8nOzmGzaGeBhyV1PNm
 USrU8DKy8M6NhY0ctw7n7AXC7p6pw24=
X-Proofpoint-ORIG-GUID: gSIdRmfbw-zuR9BEP77mJR5BDULMZIyl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX8rIiHDXfOEf5
 7x3wGC6WXWZP2J3/mmvEiMu8HI+TNaZTsFIkcNDcKhKxFdASO0DbOG1yHpY/s1k4WjwIgDsXaBE
 CKMgnLjRWbKfs3e7QwB9lfUhYCZiasgeOn7jGmA18hu1zNQDLVsyb1m37Iyh9rJL5qFG52+m6yY
 ldXC7rLtcEsrvxjw+djIFadN6ZY1SXtd2V2LP3X/goHVKkPo7V7JPnFY3V5ne+G4fiFbmWIhRjC
 ckEw2Xa5zVVYzlbBPBu8Xx9zSohDfZJyJ1PC0ol6EnQkNxogLnGZGOFsZP1Ro6j1BcI+or+Jleq
 cLEmm/9kLPKx3VcUkxy5uMXvuDlPV/d3KiwsXGe7DDtWlZo+EbtowcPiLkSnmAorveB4YcPiJhK
 c38AYCX9TLeWIesGOx4zzLxw0V3BK5xaMrRBz5reTcIdw07j7dz2vSuP8t1p5/EXCm4jsA67/js
 Yz8EfeffOdbdhkGBOyw==
X-Proofpoint-GUID: PBVf1bPg9dBwzQI4uOzlxRE8PJeScti0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040056

When the isolated PCI function probing mechanism is used in conjunction
with ARI or SR-IOV it may not find all available PCI functions. In the
case of ARI the problem is that ARI chains may be broken or not even
have a starting point when only a subset of the device's functions is
passed-through.

For SR-IOV things are more complex. Here the problem is that the check
for multifunction may fail. One example where this can occur is if the
first passed-through function is a VF with devfn 8. Now in
pci_scan_slot() this means it is fn 0 and thus multifunction doesn't get
set. Since VFs don't get multifunction set via PCI_HEADER_TYPE_MFD it
remains unset and probing stops even if there is a devfn 9.

Now, at the moment both of these issues are hidden on s390. The first
one because ARI is detected as disabled, as struct pci_bus's self is
NULL, even though firmware does enable and use ARI. The second issue is
hidden as a side effect of commit 25f39d3dcb48 ("s390/pci: Ignore RID
for isolated VFs"). This is because VFs are either put on their own
virtual bus, if the parent PF is not passed-through to the same instance,
or VFs are hotplugged once SR-IOV is enabled on the parent PF and then
pci_scan_single_device() is used.

Still, especially the first issue prevents correct detection of ARI and
the second may be a problem for other users of isolated function
probing. Fix both issues by doing the obvious thing and scanning all
possible functions which is generally safe on platforms where config
space access is virtualized and fast enough on s390 due to a short
circuit of config access for missing functions.

Cc: stable@vger.kernel.org
Fixes: 189c6c33ff42 ("PCI: Extend isolated function probing to s390")
Link: https://lore.kernel.org/linux-pci/d3f11e8562f589ddb2c1c83e74161bd8948084c3.camel@linux.ibm.com/
Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
---
 drivers/pci/probe.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index bbce3756f8f8..404dce0a4f80 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2825,16 +2825,19 @@ static int next_ari_fn(struct pci_bus *bus, struct pci_dev *dev, int fn)
 	return next_fn;
 }
 
-static int next_fn(struct pci_bus *bus, struct pci_dev *dev, int fn)
+static int next_fn(struct pci_bus *bus, struct pci_dev *dev, int fn,
+		   bool probe_all_fns)
 {
-	if (pci_ari_enabled(bus))
-		return next_ari_fn(bus, dev, fn);
+	if (!probe_all_fns) {
+		if (pci_ari_enabled(bus))
+			return next_ari_fn(bus, dev, fn);
 
+		/* only multifunction devices may have more functions */
+		if (dev && !dev->multifunction)
+			return -ENODEV;
+	}
 	if (fn >= 7)
 		return -ENODEV;
-	/* only multifunction devices may have more functions */
-	if (dev && !dev->multifunction)
-		return -ENODEV;
 
 	return fn + 1;
 }
@@ -2861,16 +2864,14 @@ static int only_one_child(struct pci_bus *bus)
 	return 0;
 }
 
-static bool pci_stop_at_missing_fn0(struct pci_bus *bus)
+static bool pci_stop_at_missing_fn0(struct pci_bus *bus, bool probe_all_fns)
 {
 	/*
-	 * Function 0 is required unless we are running on
-	 * a hypervisor that passes through individual PCI
+	 * Function 0 is required unless we are probing all
 	 * functions or the bus indicates that function 0
 	 * may be missing.
 	 */
-	return !hypervisor_isolated_pci_functions() &&
-		!(bus->bus_flags & PCI_BUS_FLAGS_MAYBE_NO_FN0);
+	return !probe_all_fns && !(bus->bus_flags & PCI_BUS_FLAGS_MAYBE_NO_FN0);
 }
 
 /**
@@ -2887,11 +2888,12 @@ static bool pci_stop_at_missing_fn0(struct pci_bus *bus)
 int pci_scan_slot(struct pci_bus *bus, int devfn)
 {
 	struct pci_dev *dev;
+	bool probe_all_fns;
 	int fn = 0, nr = 0;
 
 	if (only_one_child(bus) && (devfn > 0))
 		return 0; /* Already scanned the entire slot */
-
+	probe_all_fns = hypervisor_isolated_pci_functions();
 	do {
 		dev = pci_scan_single_device(bus, devfn + fn);
 		if (dev) {
@@ -2899,10 +2901,11 @@ int pci_scan_slot(struct pci_bus *bus, int devfn)
 				nr++;
 			if (fn > 0)
 				dev->multifunction = 1;
-		} else if (fn == 0 && pci_stop_at_missing_fn0(bus)) {
-			break;
+		} else if (fn == 0) {
+			if (pci_stop_at_missing_fn0(bus, probe_all_fns))
+				break;
 		}
-		fn = next_fn(bus, dev, fn);
+		fn = next_fn(bus, dev, fn, probe_all_fns);
 	} while (fn >= 0);
 
 	/* Only one slot has PCIe device */

-- 
2.53.0

