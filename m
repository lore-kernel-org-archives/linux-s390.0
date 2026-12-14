Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280992;
	b=Af2QNeU7728UN/utI/vpjSVONZ/jFRl8jNk+kfzd5JKH2HxmRhTYaLZSWcxjUZwmUChE
	 iNxZ1zO07d5xuShvKiTk5zaB9t+mjj8Gpl5JdoUjCNR4MUkwoluzYWddSSdJxBSgdVCxn
	 RRlmg3e0NY+0a4Y9V5oM6IltR4ALFa0Gbf5BwZCV+hKf7Ah6ibeSOsa0uWvZGs8wagQDt
	 MGy24iIP0cssfpjEw72eXA6I/JQD3k2ptQ22hTedjsgCqycw9hL9P0TgkALEy2P/Fe8wR
	 IfV+tHbDW3SbARA4/HdejxzpQ6Rq44fbsmyRv9vECimGv1pOxeatYHvWOmGUDfeuxLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pOG6gc/E6atgcolBU8/54ZvpW88SDe45M3zwvBiKfJ8=;
	b=XNqqO+emjjlC5tfQAylJNyWrlTuol4lfAFv/SH5lcvmPc8azbxZXGkrSGqcaVIgYicVM
	 w2peP5ZIt4v/mhjWb/ruzJgLa9vSejaqE3ZVf6LT9KSZgPBKQkRbzpIGZHGgrv8XDYst0
	 QfcGIkhDJYeT/d7Px+TSM+tm3XntkXbPnh0KWezJkG5WM4kv8iAv664/KOkuBcZcpTYc7
	 FKECFuMuTCkKeIUPDV+7KP0E9DijQWcxwAZU3cEcD5OG3XSBx27Oa/YNe5hzkiInJyVql
	 XhT/dT1pqlQg479W058ucE9FPauvSF4Yej9/CFzLJh5xNSLQG1dSmVxJ6uoLJaK7lQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KVYF0MQf;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752DC606A326;
	Mon, 14 Dec 2026 20:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752DC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=KVYF0MQf
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJUMbe812371;
	Mon, 14 Dec 2026 20:42:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=pOG6gc/E6atgcolBU
	8/54ZvpW88SDe45M3zwvBiKfJ8=; b=KVYF0MQfbYtyV9hb2lZlXSFl8GCAmohct
	O1w4ijguQu6xHYG++mW4vWYyKN+Mg5oK43DAW8t8KxXi6T+IhB/XF9gjUR/8eLmO
	fnyNzSCLhbFjrGIuO4kupwZtgOf5YiEUGJAF9NLbVYGAnvM/X3vWouiSmPmBTCxw
	71pKqX5hHHyq+QZy1U6FdPO0J80LQDFW/bO6xcHB2PP8o3EHBqj0+hO11VfpGdwD
	e1y3Pz4zXwLXHz51NK6UCEaPiz+iq5gzQpNZ4oXPpgoeaAQQJ1QfR7vD8wd/DJAM
	DZO2qujNKqVQDdkJkuzp0CFFDsVRBrC6qUKkRxZo+JIJhcDUZS+OA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyembhd0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:59 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEJJbMw2794729;
	Mon, 14 Dec 2026 20:42:58 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhhkjpnsq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 20:42:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BEKg3J125363036
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 20:42:03 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9AE8B58061;
	Mon, 14 Dec 2026 20:42:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6CC025803F;
	Mon, 14 Dec 2026 20:42:56 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 20:42:56 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id 35F45161427; Mon, 14 Dec 2026 21:42:55 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org,
        Sven Schnelle <svens@linux.ibm.com>, devicetree@vger.kernel.org
Subject: [PATCH v3 2/3] dt-bindings: firmware: ibm,sfa: add yaml documentation
Date: Mon, 14 Dec 2026 21:42:45 +0100
Message-ID: <20261214204250.1165227-3-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214204250.1165227-1-svens@linux.ibm.com>
References: <20261214204250.1165227-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfXxES6ID41gPxq
 VcCSTcc9gvXxZDCLgNAtQkbyKibyg2VvSqjRjmNVgmwSyBa2kLjFl3nic0NnzVUCXivpXvRyNIn
 nU+Mjfj6Zc049+RXxhLR3o5sIOzUW0g=
X-Proofpoint-GUID: lgwnzWazXXJ6yodKsXPJKuhcOy6MsDYb
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b2054d3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=gEfo2CItAAAA:8 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=vpC_0J7dbEeA0dUlcLAA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: lgwnzWazXXJ6yodKsXPJKuhcOy6MsDYb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MSBTYWx0ZWRfX73y0G5vOUgvj
 895VjRzMELY2bycyS4CWfcKQ4xoZKOEFuIKo6hqXL91EwU6BqU3Tg+cSlofL2H+LZN3exl/dcUQ
 TZx842L/NVuaWBdrgsPBG/ixQWWnqzwvb30oZiLLbJ41f75oWYYO8NBhe5Cpq01pZwhjnY+rIrf
 nLPnWsNkVDerNXt1zKRP2BzJ/5l6wizfFZzPS4K4POr086a2kzXD6qwH5HvUTaMi5XLLh/JvJkt
 Qv1f8Q/5mf+uByULXeqijsqDaAUo5x4I9lM5x03ZFZCM4Trz1vQry13hmdpoE2te4jxPhT85GL3
 hQBLuFHgtsQlirVpZzbfozwu46kUxBvP80jbfL7se64riOUz/tWa+RlAJsidgGynq3BvXRt0k/s
 Ihu2Cg/MAN3GnHkX5j4qYJhg5qWCrIXuLDWQEEx5Jg5v1QprMvsd7LNT9P+uhIyoLfMFeFWaSm4
 yK+QxjtMKPfDvqap31A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140081

ARM guests on s390 provide a memory region which can be used to
perform cryptographic/compression acceleration. Add the yaml file
describing ibm,sfa. Also add the file to MAINTAINERS.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 .../devicetree/bindings/firmware/ibm,sfa.yaml | 37 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 43 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/firmware/ibm,sfa.yaml

diff --git a/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
new file mode 100644
index 000000000000..9acb334496a8
--- /dev/null
+++ b/Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
@@ -0,0 +1,37 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/firmware/ibm,sfa.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IBM Platform acceleration for ARM guests
+
+description:
+  A memory region available on s390 in ARM guests used to perform hardware
+  acceleration functions.
+
+maintainers:
+  - Sven Schnelle <svens@linux.ibm.com>
+
+properties:
+  compatible:
+    enum:
+      - ibm,sfa-v1.0-cpacf
+      - ibm,sfa-v1.0-dfltcc
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    accelerator@0 {
+        compatible = "ibm,sfa-v1.0-cpacf";
+        reg = <0x0 0x10000>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 38fdab4554c6..d34cae326141 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24745,6 +24745,12 @@ F:	drivers/cpuidle/cpuidle-s390.c
 F:	drivers/s390/
 F:	drivers/watchdog/diag288_wdt.c
 
+S390 ARM GUEST ACCELERATION DRIVER
+M:	Sven Schnelle <svens@linux.ibm.com>
+L:	linux-s390@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/firmware/ibm,sfa.yaml
+
 S390 COMMON I/O LAYER
 M:	Vineeth Vijayan <vneethv@linux.ibm.com>
 M:	Peter Oberparleiter <oberpar@linux.ibm.com>
-- 
2.56.1

