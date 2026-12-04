Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393713;
	b=4VxEogSti2P57QKsofsOgjXlrDLPk1Wenv4KEiBY+g3Bf7IOwUnSudxWsxA0tVnRV+0o
	 IuRcPo7Ty47ie2kkT3kzdL9Yzhsy3NuqfqaZaf9POgAp1Q3oBtD65xDHWYI0+fNt8Vlot
	 OJsp5FoCgRcD2YaXBd6RXhnwHZLDfykzTO6KXlgR9QED8xFW4PynS8F/NNnh7DBue3pHz
	 /xBHu4O0L3ROgsacCo2K6sBtjB0aYGJkwWxti7620Lw1YbHLhWHPODRd90qNNeySHgSzb
	 KNNiaUxgfeQGH8ObIpbwezaqI1Wc0hxTtwNDt6G22bxDq4vDIIEXYdvIc3fQEAgL7Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HewR9ntDC0G5j9EhtbVSdfGk4Py+em7jl7N53/rjeB4=;
	b=xNVebikOehZ3h9KfNQLGQPbs+l5EX7Bhl5WKJGypTbEubTCp4jEs51IQUmaYdHzj/kKw
	 cnos3CvfMZrvLyvkCReFx6BmKqugmcd/CMt/oZ6Fn8emc1xJ9eNWvCx2YFhMdtClka13n
	 93IKz1YtOzh7hHyvPonsLZ0q/7J/ywTbD8VAP7Qk30ElEfMtM1vglhx3/2ocxw5NSaf6G
	 z26XIVzSGyw5wv5ME16vp76Rz9h6kzSKbfAMzv/2lA2ZyKzr4srELG/RwQI3xiSJ3bZtr
	 wgeLcqWRFtiBGNmaKjfV1n49urKkNkCPC1jX7hkc2j3Tk4IaqcLLKUygJlXOJTnbIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y0OOzfHM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9EF606A322;
	Fri,  4 Dec 2026 14:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9EF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Y0OOzfHM
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZ8Wh2003373;
	Fri, 4 Dec 2026 14:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HewR9n
	tDC0G5j9EhtbVSdfGk4Py+em7jl7N53/rjeB4=; b=Y0OOzfHMnUYQHyXew9Ebl/
	GtCKcZ/t0aDF0IiRy4bKCkYEJV78BZvETgWE+8Jb2aOCVRhSqgll74DLDJQg4Lcz
	zVwLLy3077Vzov7r41ovyo2j7tW9Y9OQw3qEWLXztsMyFjR15JGCbEfds6GH8TcN
	PrQSvnZEyXWv2stUdYUhVs3VtHIYnHt/W5q2HJUrOKJm2UROoB1LAPzUJlCRqVTr
	GMeDyc6iy07xXxPh5rrVqalbOQWi3Psh/rc1mJbpqBlR4UUR58PFoX/n8tHypVaT
	Wohk/KGZuwsXt0H1vfh+icUI82r41T4IEZFZpzN5wlAFfGodQBZ0mUHHbgvluKxg
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg242r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJNIf3120332;
	Fri, 4 Dec 2026 14:14:43 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jbnggjbb9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4EEfrm23855822
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:14:42 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D65BD58060;
	Fri,  4 Dec 2026 14:14:41 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C81F658061;
	Fri,  4 Dec 2026 14:14:37 +0000 (GMT)
Received: from [127.0.1.1] (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 14:14:37 +0000 (GMT)
From: Niklas Schnelle <schnelle@linux.ibm.com>
Date: Fri, 04 Dec 2026 15:14:05 +0100
Subject: [PATCH v6 4/4] PCI: s390: Handle ARI on bus without associated
 struct pci_dev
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
Message-Id: <20261204-ari_no_bus_dev-v6-4-855e75237600@linux.ibm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4332;
 i=schnelle@linux.ibm.com; h=from:subject:message-id;
 bh=9dIwIfDR49g4oDwu3mJuoleuNpV9anwbUNERiqW6ZGc=;
 b=owGbwMvMwCX2Wz534YHOJ2GMp9WSGLKFTu3WiqqQbGS6Fbx51sMLPx/JzfC2U9q11+RMwY9tj
 B8PrhN931HKwiDGxSArpsiyqMvZb13BFNM9Qf0dMHNYmUCGMHBxCsBEym0YGc4KzjqowRRer7in
 s0rxju2hr8r34rdmz29ptp6+yKBkTRAjw8bfPpf2yDrPVjj5vc/9nqx7fKK01aJF819XzXU+JiP
 +hwEA
X-Developer-Key: i=schnelle@linux.ibm.com; a=openpgp;
 fpr=9DB000B2D2752030A5F72DDCAFE43F15E8C26090
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: tjUJeGqYbTjrHK_t8m7assf1qowj9zAB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfXxuyqKmkGnEsi
 dHXEqUeiqEFDCK22modeVX0JCQN8dbY+vCII+LP0JTHwXPp0ZJMSZo1Mve85ndeU9bkZjr//4QN
 YJSFUXuiMlpqSUWXbdFDIJbo7jSjxg4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX8K4OMD2aiirL
 5OZSkI+GzdnrfwA0rmhSn7szW5d6hOOgyiuor1P82q1NZ7zO7QG/zBvEFV1BZtPbs3YdB7HKYCh
 5h3gwjXeHuGkAcEcOj5loA/F0VO7wi8PF9xIp5re//5tvSxiHOMPZZhDWHo5izaK/WR+1Kkd9GM
 aVTAjjj3F6/S3w0ZBvu58Vo1NpUoWSCS+DDMHn+jAS4BqDvO+KTERhnckJFQGIgEE178n4Tr0l3
 q1pO4rcqY7Ic3qcSLcokcZJa0uU4U5fU4g6H9tUAXohwrG/OiJ5yoRp1QBtPYqqHeUXbM7lgkO0
 KCxpPtMl2D+iaKzjHx6x8MNNOpSxstyGzuvzZB/YydlBM4va9V2AnUNL+tCj0HuPZ6AiRL/JTt8
 otU1VpIzlAYzYUYqoizMAopkNh3xZWqNgsn6oXF12K1Xgy8QBjEmg5oE+zIzy7amn2qKABpjk5w
 x5snWJJyyrNJ4tu4w6g==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12cad4 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=eWnx4U2jtIa7uR6ULugA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: xyVWGH53dWgWJ8uQosBf-EqZ_eLXGejc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040056

On s390 PCI buses are virtualized and the downstream ports are
invisible to the OS and self in struct pci_bus is NULL. This associated
struct pci_dev is however relied upon in pci_ari_enabled() to check
whether ARI is enabled for the bus. ARI is therefore always detected as
disabled. At the same time, firmware on s390 always enables and relies
upon ARI thus causing a mismatch.

Despite simply being a mismatch this causes problems as some PCI devices
present a different SR-IOV topology depending on PCI_SRIOV_CTRL_ARI.

A similar mismatch may occur with SR-IOV when virtfn_add_bus() creates new
buses with no associated struct pci_dev. Here too pci_ari_enabled()
on these buses returns false even if ARI is actually used.

Prevent both mismatches by moving the ari_enabled flag from struct
pci_dev to struct pci_bus making it independent from self in struct
pci_bus. Let the bus inherit the ari_enabled state from its parent bus
when there is no bridge device such that buses added by virtfn_add_bus()
match their parent. For s390 set ari_enabled unconditionally on all
buses in the awareness that all PCIe ports on s390 systems are ARI
capable.

Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
---
 arch/s390/pci/pci_bus.c | 9 ++++++++-
 drivers/pci/pci.c       | 4 ++--
 drivers/pci/probe.c     | 1 +
 include/linux/pci.h     | 4 ++--
 4 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/arch/s390/pci/pci_bus.c b/arch/s390/pci/pci_bus.c
index 36a4807285fa..df2fa3de3e78 100644
--- a/arch/s390/pci/pci_bus.c
+++ b/arch/s390/pci/pci_bus.c
@@ -192,7 +192,14 @@ static int zpci_bus_create_pci_bus(struct zpci_bus *zbus, struct zpci_dev *fr, s
 	bus = pci_create_root_bus(NULL, ZPCI_BUS_NR, ops, zbus, &zbus->resources);
 	if (!bus)
 		goto out_remove_msi_domain;
-
+	/*
+	 * On s390 PCI buses are virtualized and the bridge
+	 * devices are invisible to the OS.  Thus the normal
+	 * ARI detection does not work. At the same time firmware
+	 * has always enabled ARI. Reflect the actual state by
+	 * setting ari_enabled unconditionally on the bus.
+	 */
+	bus->ari_enabled = 1;
 	zbus->bus = bus;
 	dev_set_msi_domain(&zbus->bus->dev, zbus->msi_parent_domain);
 
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..5b095a4ecbee 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3603,11 +3603,11 @@ void pci_configure_ari(struct pci_dev *dev)
 	if (pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ARI)) {
 		pcie_capability_set_word(bridge, PCI_EXP_DEVCTL2,
 					 PCI_EXP_DEVCTL2_ARI);
-		bridge->ari_enabled = 1;
+		dev->bus->ari_enabled = 1;
 	} else {
 		pcie_capability_clear_word(bridge, PCI_EXP_DEVCTL2,
 					   PCI_EXP_DEVCTL2_ARI);
-		bridge->ari_enabled = 0;
+		dev->bus->ari_enabled = 0;
 	}
 }
 
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 404dce0a4f80..fca0344957c8 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -1240,6 +1240,7 @@ static struct pci_bus *pci_alloc_child_bus(struct pci_bus *parent,
 
 	if (!bridge) {
 		child->dev.parent = parent->bridge;
+		child->ari_enabled = parent->ari_enabled;
 		goto add_dev;
 	}
 
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 5cac6b6d4094..f1e66205d21b 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -474,7 +474,6 @@ struct pci_dev {
 	unsigned int	irq_reroute_variant:2;	/* Needs IRQ rerouting variant */
 	unsigned int	msi_enabled:1;
 	unsigned int	msix_enabled:1;
-	unsigned int	ari_enabled:1;		/* ARI forwarding */
 	unsigned int	ats_enabled:1;		/* Address Translation Svc */
 	unsigned int	pasid_enabled:1;	/* Process Address Space ID */
 	unsigned int	pri_enabled:1;		/* Page Request Interface */
@@ -744,6 +743,7 @@ struct pci_bus {
 	unsigned int		is_added:1;
 	unsigned int		unsafe_warn:1;	/* warned about RW1C config write */
 	unsigned int		flit_mode:1;	/* Link in Flit mode */
+	unsigned int		ari_enabled:1;   /* ARI forwarding */
 };
 
 #define to_pci_bus(n)	container_of(n, struct pci_bus, dev)
@@ -2899,7 +2899,7 @@ static inline bool pci_is_dev_assigned(struct pci_dev *pdev)
  */
 static inline bool pci_ari_enabled(struct pci_bus *bus)
 {
-	return bus->self && bus->self->ari_enabled;
+	return bus->ari_enabled;
 }
 
 /**

-- 
2.53.0

