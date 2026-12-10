Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913787;
	b=hXnzqpZxTsUly2/PevgJpGE2LoCk+VNZg3IAmcjyRhS2zLGWEFWvB1s5De2rO94WorIf
	 BgwUhCevJuwkVRLPhNLq/FQHKG8FgoyHBu3U3aOzAtFfN5VwQq1Tx6ry0ZCgsJy1vRbu6
	 uygDKdonWtNLoqGREbMRg0ZkTqgEy+ODyvnlV325cHm4n1fV06GXESyxtdRYmfYq5mwpN
	 ETHocrCNLxBdxzKBMHCr80x640GhMD/mhI74+bWwj6DziflZdOHYowuFVkPr8oEhKKiB7
	 DVspdbAFIIqZxAtUepvrgY66erXYREUzmd2lBvkEFd/3a4SHr8AuRWdya8zhXZXc/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w0VYfe0hNcOoGGZXwMqNDLxEvJVwdZC8kZQLkJR2l8g=;
	b=IW82eqjTCksVMSaWf4mblZxHJXAEucsJE/b7qVtRLVFpHk2VFm99K81/4y0UG2tYZC2h
	 p2LNdg13rqrgn9NGrAMC3MFxuIY+Nol59nODFHFn2kG345HE9yjqxmyl6fV6e5iLwPhn1
	 l+qJkAPDJ7UpUs85UNbfyaqZ+XsNBFbEkC/v+rhmCiCcKAaKPxueHOl7iLnmN63R2Qd3j
	 C3rn5F1lSlEFZoVOI2PKHd4jX9F8NbqI6Bhe2OLVRWaTnQduBgsYp2Ylh0fwTBlTPfmgI
	 RF0xDCfmxxE+AyhguFDg+BRhrDo/qsP5WI7M5dxJpgJ/LeNYt1OT1zB4jmouk57fEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OvOER2Ci;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF51606A338;
	Thu, 10 Dec 2026 14:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF51606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OvOER2Ci
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5lg5L073367;
	Thu, 10 Dec 2026 14:42:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=w0VYfe0hNcOoGGZXw
	MqNDLxEvJVwdZC8kZQLkJR2l8g=; b=OvOER2Ciz7L77v9U9gWLF6Nd9dJpfBIvm
	pvybKtVsCZ38D5hoas28LNmYn8RVk+2EZqCrc+uW1yL5J1eRmmJz2+WtweWTg9Z3
	M3TMMV2Rdg9j9TTZ9wnjQPbe5e10vGhSgthPOXRdQqIwXVKLDpPChXbkfexwELOy
	KNBfe24tiwEbPn4r5AsfMriJfg2tVdPv4JcflKIKAllwp5jpvUczhy4V9lvfC5IG
	hOGWv6jXHrkyFZCmB7/svw/3PhqEqGvkg3LIwL4UFuKsVCOGGmqV3sBNNjhad7QF
	ftjfU7pPupYSNG3ofJaXF58c4Bo9U2/DKpM2FSDfV1xyk0J4ZkYiQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43ht22-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:42:54 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAECqLq146131;
	Thu, 10 Dec 2026 14:42:53 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfsmj102e-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 14:42:53 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BAEgqDW47645024
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 14:42:52 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 34C885805A;
	Thu, 10 Dec 2026 14:42:52 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F349158052;
	Thu, 10 Dec 2026 14:42:51 +0000 (GMT)
Received: from tuxmaker.boeblingen.de.ibm.com (unknown [9.87.85.9])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Thu, 10 Dec 2026 14:42:51 +0000 (GMT)
Received: by tuxmaker.boeblingen.de.ibm.com (Postfix, from userid 55390)
	id BE7B416140D; Thu, 10 Dec 2026 15:42:50 +0100 (CET)
From: Sven Schnelle <svens@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sven Schnelle <svens@linux.ibm.com>
Cc: Robin Murphy <robin.murphy@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2 2/3] dt-bindings: firmware: ibm,arm64-accel: add yaml documentation
Date: Thu, 10 Dec 2026 15:42:36 +0100
Message-ID: <20261210144240.351272-3-svens@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210144240.351272-1-svens@linux.ibm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfXz5QXLn2ZNCD7
 8w8P4P4N4bsnIXpd9XUhraxMUIcF+io+OW/yPvcTtv0w6zWhWbsj1tRp0rIDRLEWWiVSXR+Nqu/
 wiHDAf45dqsStMl7yhUWmjVfyOJOWZjARMjyWQhvusshiCdZqiJklRnpxAyJkNK1sqoH8Knfb5r
 4jNp/NBLcftLawAH0PTlRasMhqSicY1mg4Th4qkk4T+MwulNaBIOyUOamxe1rP+3HX+LltbTnfE
 mu0pPKFdMsODVlctQ3tt9BZ5DGzywWs38qbQwt6FnIqpwQ8NmjCpQgCbzpUddhJ/z1Tp+Vbd6oA
 TMwlrfIE4qx8jl5XQUWfPQN9K+GsnX67znqzi4OAZXnxjVjbzKEICXVgklrNbrbrqUhgGRMGelf
 V7GDgcx2pQfeJVtlUuUmeVnwxm8tk1oDt9fzuDS311cq8E4GA/UmJxBxCRzXL/oCFfrhIjTm2BV
 ut8k95Mpktlj73lRbWw==
X-Proofpoint-GUID: GkMZ3PlXwc2lm6r1sb7fVvLgVc3RFi1j
X-Proofpoint-ORIG-GUID: GkMZ3PlXwc2lm6r1sb7fVvLgVc3RFi1j
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1aba6e cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=gEfo2CItAAAA:8 a=VnNF1IyMAAAA:8 a=VwQbUJbxAAAA:8
 a=vpC_0J7dbEeA0dUlcLAA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX+8zX+A8dgBPv
 /PZ8UeoLbJHMqtfAahZEKJhLY77Qbaezcn+xPV29QBpCR3Z3sBwaNs3Y4jk6Kp8KoRG7BmRYHqK
 +jE7tX7XVtre1G9lHF1H9iCpgw0vgTE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

ARM guests on s390 provide a memory region which can be used to
perform cryptographic/compression acceleration. Add the yaml file
describing ibm,arm64-accel. Also add the file to MAINTAINERS.

Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
---
 .../bindings/firmware/ibm,platform-accel.yaml | 37 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 43 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/firmware/ibm,platform-accel.yaml

diff --git a/Documentation/devicetree/bindings/firmware/ibm,platform-accel.yaml b/Documentation/devicetree/bindings/firmware/ibm,platform-accel.yaml
new file mode 100644
index 000000000000..7c1e5d8c7ccd
--- /dev/null
+++ b/Documentation/devicetree/bindings/firmware/ibm,platform-accel.yaml
@@ -0,0 +1,37 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/firmware/ibm,platform-accel.yaml#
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
+      - ibm,platform-accel-v1.0-cpacf
+      - ibm,platform-accel-v1.0-dfltcc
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
+    platform-accel@0 {
+        compatible = "ibm,platform-accel-v1.0-cpacf";
+        reg = <0x0 0x10000>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..8ada9098c7c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24900,6 +24900,12 @@ L:	linux-s390@vger.kernel.org
 S:	Supported
 F:	drivers/s390/scsi/zfcp_*
 
+S390 ARM GUEST ACCELERATION DRIVER
+M:	Sven Schnelle <svens@linux.ibm.com>
+L:	linux-s390@vger.kernel.org
+S:	Supported
+F:	Documentation/devicetree/bindings/firmware/ibm,arm64-accel.yaml
+
 SAA6588 RDS RECEIVER DRIVER
 M:	Hans Verkuil <hverkuil@kernel.org>
 L:	linux-media@vger.kernel.org
-- 
2.56.1

