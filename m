Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393696;
	b=ZqU1g6vmFKmoBGoy3ikcGm+IpIzIVPHTYjGqdMB5d1EXVH7nTeyRR2XJfw7wIyOdo+dI
	 WyO0fE2qYNdobYTFqaQ9doHHLXgUDKTndTB522hQTkdPX1QuZcXBjW7MypppUSiM4wCJC
	 AlpqS4O4MQV3Y8ZA0PMjVpIvS0iR4l+VrbRAPn0x0jMzQrko9l+9PBXwhOMAP7RHwGEXu
	 xy8wl6vp+yqOauwCSCqs98WB2TsrDQfUZh6lJog9iE/HHTND9KE23FXnrDA0Cn96Xv6td
	 zdMGkGX0R7S665BbTE1WHo5Jhme6zaH2xUf7Op2jSEdt91G5uDigbgT2cD2RX6ApNyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393696;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+s5wKnTZ5PoFKBP/L1MfGAc6S3aBE6IoW3n9+oA2VMc=;
	b=QTy/qZ16vvB+OzHFQieTa/3aiMQtL/edJe0DyRl54dqXLacI/ieDGfZLKc/nGEEmtX+/
	 xc1pr6oYD+7jng2J4VeK2ckarNI8qNxliAZnLFexa4sl3BVj64ZOffQsTDji9DLrPH3ll
	 cwX/plGphtO+Pn3kmA2tVcpxsOIAGAKdB0gplkS3rgN9BJT/D9psb1BEBawaLIlBpob/6
	 HhADTrgo+uFG14RBtxZXGnYfA5SIwzzfP7kC/RVE8scYVD9MOBqXJodW8KJB4jdbOOYyP
	 1lkdVUmD/5bkmCjmQJ8PQjrIugEj0vwyBpKHF34TJTc5M0Q7Kl8AwQFWEQYr18HuxWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bMDlzLvu;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F06B606A322;
	Fri,  4 Dec 2026 14:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F06B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bMDlzLvu
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYZk52008455;
	Fri, 4 Dec 2026 14:14:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=+s5wKn
	TZ5PoFKBP/L1MfGAc6S3aBE6IoW3n9+oA2VMc=; b=bMDlzLvu0wxLEWhogbA7YH
	S+bc9Ou897/y4yBkFBSEB8TninB8ADowt7KqmxsaFGt4/k5OFvWX94NNILRIhAbo
	L6/6P9NprplfGFro3VXBREaZs6WNyZOZosn0JuWLsXg+aNnSYLKGxqdgGLneNipv
	/2llgrrVQiPNRcJa5HTWg/bbS7o+201F3uBjuh5SNxCTEyHSKGGaorJe+XqGxKAq
	dVq5b4WK1hdbKoZFaGwR12x8/PJLMJprRhtE8Vn9WyKIw+WrBeAZ7Hx+atPmbCNi
	HLAQH51EnWIxo/KOzw+6tBOD58fwkB9D15MzY2QL/o/IRG64Gj2qfy04GjNX4v3w
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqget7bu-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:35 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJJXf1936687;
	Fri, 4 Dec 2026 14:14:35 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1nwex-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:35 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4EEXTu42598874
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:14:33 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4090A58060;
	Fri,  4 Dec 2026 14:14:33 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2C40858056;
	Fri,  4 Dec 2026 14:14:29 +0000 (GMT)
Received: from [127.0.1.1] (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 14:14:29 +0000 (GMT)
From: Niklas Schnelle <schnelle@linux.ibm.com>
Date: Fri, 04 Dec 2026 15:14:03 +0100
Subject: [PATCH v6 2/4] PCI: loongson: Handle missing function 0 explicitly
 not via isolated functions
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
Message-Id: <20261204-ari_no_bus_dev-v6-2-855e75237600@linux.ibm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5319;
 i=schnelle@linux.ibm.com; h=from:subject:message-id;
 bh=4x8Q470EKKFw5RD7pmwi85OCXtse7fQvqsWHR8hJmvo=;
 b=owGbwMvMwCX2Wz534YHOJ2GMp9WSGLKFTu0+t1uP1b5v6lTGmDP3jz/YfeD0hadfzhkp9x6Zl
 O0ZauiyvKOUhUGMi0FWTJFlUZez37qCKaZ7gvo7YOawMoEMYeDiFICJdPowMswK/91jEyLhvv9v
 faZeXliOuSr7kcnL2a/xreWzkIrkZWNkOPzn2A8NvtVBE1TNywIXPJhwet+tnTmH+lI9I887z6g
 O5gMA
X-Developer-Key: i=schnelle@linux.ibm.com; a=openpgp;
 fpr=9DB000B2D2752030A5F72DDCAFE43F15E8C26090
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX1HC4VlElAu+K
 r9A5pjXMKEg9AaZt3pivEwzpXdWg0JXqNwJekNR+fQ/q+XlZLca75PBdnlnbMRiw2vsRzQa/se4
 T7Mm16U3G90u3hK4lrN+HlrSpRIPAE4Ih28TiS0DS5k0RUMOXyUKitRuCB7uk4a/zZn8J36BfXj
 2UJfaxOPoAumE0oOdopZl7mS/PcUg4L3zNSHlGtr+pkQkgDZzzmCqDQR/BMKaQrjbu9oO4jlFKK
 KShk2riI0zzTB/FSJvC9cgnwNAZlf0Hhr1SLwAjfXZJD7v0mVVaZ0wec0pumVblrPkRYmT2JZ6M
 0S0Pxuy6VrZve5OGwFEstOdjtm2wGSKL1rpLzgFDUYlzpDjvaRsXOEdx5zvwR2F0tpz4SrlSqod
 jnojsu5LSevB2PMmVYW3xIBRvhEWHfpXNrmYW9q/hxVwwRDp2eqNhiETq/hONocmupmR3ih1eD6
 BQdrGWOllA/PeDEMJSA==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12cacc cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=8kURByE-XnGjBzehykYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 7KqmC96WqAfgl7JVs7NSgRr4IGnKSrZa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX2TYpfkXOGJsi
 OlThhPuNw+zcvPFq3Uoj69kRSisfCvTLzG6KuvuTMqBxnHJEc8nw4N5weVpnhzqAbUs9Qc0wUoJ
 JKHHs1Uf5HNQZfe1xeiQJqtws33AvYU=
X-Proofpoint-ORIG-GUID: PvlgcQL2sHGo5-7yeoMuB1FaB7BYuXDC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040056

Since commit a02fd05661d7 ("PCI: Extend isolated function probing to
LoongArch") LoongArch indicates support for isolated PCI functions. In
later patch proposals it turned out however that the real use case for
LoongArch is actually a hardware quirk where a PCI device has function
0 disabled. At the same time some Loongson systems can't handle
probing for PCI functions blind as seen at the link. This is however
required to handle arbitrary topologies of isolated PCI functions. Thus
interfering with the primary use case of isolated PCI function probing
on hypervisors that pass-through individual functions.

Detangle this mess by introducing an explicit PCI bus flag for the bare
metal use case of missing PCI function 0 which triggers the same
behavior as current isolated function probing. With the bare metal case
handled stop claiming isolated PCI function pass-through for LoongArch.

Cc: stable@vger.kernel.org
Fixes: a02fd05661d7 ("PCI: Extend isolated function probing to LoongArch")
Link: https://lore.kernel.org/lkml/CAAhV-H6qqppoX_G5KrWmPor16bXfvNTE2x8Xx6yajAYPqxpigw@mail.gmail.com/
Link: https://lore.kernel.org/linux-pci/20251014074100.2149737-1-chenhuacai@loongson.cn/
Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
---
 drivers/pci/controller/pci-loongson.c | 16 ++++++++++++++++
 drivers/pci/probe.c                   | 22 ++++++++++++++--------
 include/linux/hypervisor.h            |  3 ---
 include/linux/pci.h                   |  1 +
 4 files changed, 31 insertions(+), 11 deletions(-)

diff --git a/drivers/pci/controller/pci-loongson.c b/drivers/pci/controller/pci-loongson.c
index 6c0b7a3f4ba0..6241b8038fe1 100644
--- a/drivers/pci/controller/pci-loongson.c
+++ b/drivers/pci/controller/pci-loongson.c
@@ -252,6 +252,19 @@ static void __iomem *cfg1_map(struct loongson_pci *priv, struct pci_bus *bus,
 	return priv->cfg1_base + addroff;
 }
 
+static int pci_loongson_add_bus(struct pci_bus *bus)
+{
+	/*
+	 * Some Loongson systems rely on PCI devices with
+	 * a disabled function 0. Tell common code to keep looking
+	 * for PCI functions even if function 0 is missing.
+	 * This does not drop the checks for ARI and multifunction.
+	 */
+	bus->bus_flags |= PCI_BUS_FLAGS_MAYBE_NO_FN0;
+
+	return 0;
+}
+
 static bool pdev_may_exist(struct pci_bus *bus, unsigned int device,
 			   unsigned int function)
 {
@@ -317,6 +330,7 @@ static struct pci_ops loongson_pci_ops = {
 	.map_bus = pci_loongson_map_bus,
 	.read	= pci_generic_config_read,
 	.write	= pci_generic_config_write,
+	.add_bus = pci_loongson_add_bus,
 };
 
 /* RS780/SR5690 only accept 32-bit PCI config operations */
@@ -324,6 +338,7 @@ static struct pci_ops loongson_pci_ops32 = {
 	.map_bus = pci_loongson_map_bus,
 	.read	= pci_generic_config_read32,
 	.write	= pci_generic_config_write32,
+	.add_bus = pci_loongson_add_bus,
 };
 
 static const struct loongson_pci_data ls2k_pci_data = {
@@ -441,6 +456,7 @@ const struct pci_ecam_ops loongson_pci_ecam_ops = {
 		.map_bus = pci_loongson_map_bus,
 		.read	 = pci_generic_config_read,
 		.write	 = pci_generic_config_write,
+		.add_bus = pci_loongson_add_bus,
 	}
 };
 
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 9a178e0e5f7f..bbce3756f8f8 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2861,6 +2861,18 @@ static int only_one_child(struct pci_bus *bus)
 	return 0;
 }
 
+static bool pci_stop_at_missing_fn0(struct pci_bus *bus)
+{
+	/*
+	 * Function 0 is required unless we are running on
+	 * a hypervisor that passes through individual PCI
+	 * functions or the bus indicates that function 0
+	 * may be missing.
+	 */
+	return !hypervisor_isolated_pci_functions() &&
+		!(bus->bus_flags & PCI_BUS_FLAGS_MAYBE_NO_FN0);
+}
+
 /**
  * pci_scan_slot - Scan a PCI slot on a bus for devices
  * @bus: PCI bus to scan
@@ -2887,14 +2899,8 @@ int pci_scan_slot(struct pci_bus *bus, int devfn)
 				nr++;
 			if (fn > 0)
 				dev->multifunction = 1;
-		} else if (fn == 0) {
-			/*
-			 * Function 0 is required unless we are running on
-			 * a hypervisor that passes through individual PCI
-			 * functions.
-			 */
-			if (!hypervisor_isolated_pci_functions())
-				break;
+		} else if (fn == 0 && pci_stop_at_missing_fn0(bus)) {
+			break;
 		}
 		fn = next_fn(bus, dev, fn);
 	} while (fn >= 0);
diff --git a/include/linux/hypervisor.h b/include/linux/hypervisor.h
index ce5a173bdefb..d94cb3e020b3 100644
--- a/include/linux/hypervisor.h
+++ b/include/linux/hypervisor.h
@@ -39,9 +39,6 @@ static inline bool hypervisor_isolated_pci_functions(void)
 	if (IS_ENABLED(CONFIG_S390))
 		return true;
 
-	if (IS_ENABLED(CONFIG_LOONGARCH))
-		return true;
-
 	return jailhouse_paravirt();
 }
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index aa3765a20a96..5cac6b6d4094 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -279,6 +279,7 @@ enum pci_bus_flags {
 	PCI_BUS_FLAGS_NO_MMRBC	= (__force pci_bus_flags_t) 2,
 	PCI_BUS_FLAGS_NO_AERSID	= (__force pci_bus_flags_t) 4,
 	PCI_BUS_FLAGS_NO_EXTCFG	= (__force pci_bus_flags_t) 8,
+	PCI_BUS_FLAGS_MAYBE_NO_FN0 = (__force pci_bus_flags_t) 16,
 };
 
 /* Values from Link Status register, PCIe r3.1, sec 7.8.8 */

-- 
2.53.0

