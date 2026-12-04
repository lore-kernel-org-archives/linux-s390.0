Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386244;
	b=koTgVDucWvsOyakF1Up5A8ftq6fXtowh+mTloyuJKMKZ8FghOIClVYDWQ++7P2djyO3q
	 M9pYSejmtxj8GhlPXfuHZixaXsz9dH+l+2TbwViWtjFwR9G8hZp4QvkQBKw6n9XSeqxoY
	 sRVFV1pZifjU3hR1UoofqBafNzwzVzcQnvLBhBB5AeyjxeSr8csuDegS/4OFDsksP1QAa
	 Vf+E/+cNaVMK4VigNCVaTJRy1ylA7MXZ7yNz+QqvgbMxmOve29bp7GAQSpfxFvHE9MAJ/
	 ovAjN9asDWANoz6Rv3fkdhSc6lYGT93fc1cQeN83D/dCJ0DBLozInk3soXeCMaLJXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ylWGQNkMuHyDW2QZG3vIbImTITpnoGC/vdW5ANSM+N8=;
	b=5jnXhNn/vk+ymWFl645A3Berlik1g7wjUx/8ysa5VSdmOZ12VjYcWicQEvuOrVrWdg5s
	 MYeU6xyR6/R9tx/4mSbr6hCBFU/vGaVfuQKOEG73ryjghNkk62Ub1t5yDCu616jmKchox
	 IM62tN/T4BdT3HQqNQB75BEowAAZC1uXBrBNzmzUAV5F0aWKo8cmN8ehVxCVUoGjTvztd
	 ODqNyA+C99Ty+iRVlVHLD58nqD62aCbLRt+AoDfOETBjBkgJ+WGcBfSgJK45z1vOS8MEH
	 3LEbtlWP6T3iEUfkDoh9LfzmuAZKjfvPXU+Qmcb+zK+t6ZjMfZ25/jE+fGQBXbgh6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DqaOLIYC;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD81606A33A;
	Fri,  4 Dec 2026 12:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD81606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DqaOLIYC
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYmWY2002360;
	Fri, 4 Dec 2026 12:10:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=ylWGQN
	kMuHyDW2QZG3vIbImTITpnoGC/vdW5ANSM+N8=; b=DqaOLIYCUh9KHkLe6iFdlN
	kk56csROsaNB9AHyEEaKw7Anc2nAJmXK895Wha5kEVmxBnXOsgJYYuhpFmZZL02O
	7RuUlBvjlmxQwzV22DBreyfY0adHrcHVxSh7p74SiKYp1hq2FFYVxoy6RitPMJC5
	xClknJNJ6lf4PCSjL76LKl5Tlu78SO2NJm6IAmFOyI93djNv3UpyXy3ok1vRzhyH
	1KZhWBFXY1i0DduqkSbnjRMvtYvgvLRnkMLCjKnCh74syiGczsq3YjYGX/a8EbNP
	2aDsbR/zK7h/pUU/4LXTBFhuqdnETJayeWPaFR/I8oBS7hAML+0MRzXO4Y50ukjg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg1d5f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:11 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJaxS3436444;
	Fri, 4 Dec 2026 12:10:10 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa5t5b-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:10 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CA96231982100
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:09 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4253058050;
	Fri,  4 Dec 2026 12:10:09 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C4F9758056;
	Fri,  4 Dec 2026 12:10:04 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:04 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:15 +0100
Subject: [PATCH 03/10] KVM: s390: Share mcck_volatile_info between KVMs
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
Message-Id: <20261204-host-irq-v1-3-a8387ee8a380@linux.ibm.com>
References: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
In-Reply-To: <20261204-host-irq-v1-0-a8387ee8a380@linux.ibm.com>
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
        Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
        Arnaldo Carvalho de Melo <acme@kernel.org>,
        Namhyung Kim <namhyung@kernel.org>,
        Mark Rutland <mark.rutland@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        James Clark <james.clark@linaro.org>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        Andreas Grapentin <gra@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=9c4SPQ1y4hNcuYtWSN0EhmrKF6WSUaBXOQWbomlOhj4=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq1+rlF5XhXlovNdGrdrvp6y9ybyJOcGDaJF/
 hN1W1SOXhGJAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtfgAKCRB1INbdJPJK
 Jzs7EACcT3Tbb2kgou3gt9KMpe/XTGZLkT0UGj+qkQtYCr9TKWJ9h7xzKqXULZ2Z/pCT2nokMxX
 njScnZoToaF8sNnymTpWHAFALbwEiQH7BE1RHTuGS7w/5TSm17ASNJophn7CTf+ZCB24Nli9w5m
 G9mwWIdOg2ZO0bn/hXzdjIDSJ8D3c7N5MI2gMXKoZ9xZiGyTnAZZ/h9G26DF1FfsOM2yD+uzOCu
 RCdEOrkYuOxisOnG0Yo2KuSpCxvzvrqvpIDqtjARgoxU+5hXYLb1sAXGj36v8Fv2LVZOgQFUyJU
 cHQMSbCgjLJgXsD+pn1cRYO01zvzUxIng/h54SPqwuU6UvlS/I14nOs4X4qUUOjHMXHgtj2ybHF
 VyT/YnrlAE/P373SvFE+ZpluF+Y/x6JGQ8vdG2myNnQIY5Zr592EZOtJho5cwK9TApaSarwgr+F
 AkjEAMBI2+1UvRohPCz8sRugII0Yv3lhZmj1SuepAKalsyXDpvEuNIoS71uBaXZsFfoR32U7cNK
 IQMQwglN16SmC5tG8aiSQIFAL5nW8202JP2/oKDN2RtpxXlSPqgqcp/LZMX0ecEaqAUeJJmn9Ny
 hFQOZhOW7KexYgBXyuErkjAglGXCLoLZOoT7Agwp4dQepR2FlI4aTGkBvF0tCBEeqf6nqkSIZ+/
 kfoKDW5qnyYr7fg==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: 9z53Yvx-yCr2_XkkH3ZtGyLkTeUp8Sqw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXwXz9uqvHxHxG
 FJBj2uWmh1DWgTQm2NSnppqDLSYRqjQkYKjYgxhXCAwL2GiV6aFqhnEsLgejia3W1JRd0rUSl0f
 KBVVvI/kj3/y8jFYRNRYEkFOGLxi66I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX4DmE/da8J/ja
 hHYJvEckz5RbnKjwSv8qpFESOlw/zVV3pCEyLDhk0DT/oPLQzHbc6MzxIimjLSun4goWKT8bqSD
 JA5M9LAH/RY/fy5iQUR2/gYQ2ydquNw7BEBBtCAjvWL4T6SVMZJDSQ3k4v3UpU9GuP8pVSPKjx+
 kTzm2Rb3/vukcai5kG+jbaVyoeOdWKNx2H7DsMNuvqJ+p7WP7OaiXct6whCkJfobba9Za6KFAx5
 KKQTfPgnmI5UJUcj5Bz3E/JLvIT7LTJdIVr2IxiygBEwjkPZ/HoA3z2qjDWLw03bNAcVuVu5IdO
 sNEyZk9HWTlwl6UScAS77XLIZaooRCMKTNd26GeQ1XUwig4oY1FGs4n5t5elV25qg93FXq2EBxB
 VRckpiG9HUXLZS9dkUkpWH0OR+rpZmPLAMVF9MCOmX7VL7V0s+kIKdIesJaCjeblu4fglL8Lvu6
 6vB0CfcQ6XeGHnzXfQA==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12ada3 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=G19-QvZynb611xiFCygA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 3fpmuu39-nLHQVdPy7JprlKvZgPNZK_D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1011
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

From: Steffen Eiden <seiden@linux.ibm.com>

Move mcck_volatile_info from asm/kvm_host_s390_types.h to
asm/kvm_host_types.h such that both KVMs can use the machine check
information to be able to handle machine checks while the CPU is in the
guest mode.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
---
 arch/s390/include/asm/kvm_host_s390_types.h | 14 --------------
 arch/s390/include/asm/kvm_host_types.h      | 14 ++++++++++++++
 2 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/arch/s390/include/asm/kvm_host_s390_types.h b/arch/s390/include/asm/kvm_host_s390_types.h
index 9e348a530421..d7a5eecf0444 100644
--- a/arch/s390/include/asm/kvm_host_s390_types.h
+++ b/arch/s390/include/asm/kvm_host_s390_types.h
@@ -88,20 +88,6 @@ struct esca_block {
 	struct esca_entry cpu[KVM_S390_ESCA_CPU_SLOTS];
 };
 
-/*
- * This struct is used to store some machine check info from lowcore
- * for machine checks that happen while the guest is running.
- * This info in host's lowcore might be overwritten by a second machine
- * check from host when host is in the machine check's high-level handling.
- * The size is 24 bytes.
- */
-struct mcck_volatile_info {
-	__u64 mcic;
-	__u64 failing_storage_address;
-	__u32 ext_damage_code;
-	__u32 reserved;
-};
-
 #define CR0_INITIAL_MASK (CR0_UNUSED_56 | CR0_INTERRUPT_KEY_SUBMASK | \
 			  CR0_MEASUREMENT_ALERT_SUBMASK)
 #define CR14_INITIAL_MASK (CR14_UNUSED_32 | CR14_UNUSED_33 | \
diff --git a/arch/s390/include/asm/kvm_host_types.h b/arch/s390/include/asm/kvm_host_types.h
index d308739ebcf5..4cb7c35f11d4 100644
--- a/arch/s390/include/asm/kvm_host_types.h
+++ b/arch/s390/include/asm/kvm_host_types.h
@@ -3,6 +3,20 @@
 #ifndef ASM_KVM_HOST_TYPES_H
 #define ASM_KVM_HOST_TYPES_H
 
+#include <linux/types.h>
+
+/*
+ * Stores machine check info from the lowcore for machine checks that occur
+ * while a guest is running. The lowcore fields may be overwritten by a
+ * subsequent host machine check before high-level handling runs.
+ */
+struct mcck_volatile_info {
+	__u64 mcic;
+	__u64 failing_storage_address;
+	__u32 ext_damage_code;
+	__u32 reserved;
+};
+
 #ifdef KVM_S390_ARM64
 #include <asm/kvm_host_arm64_types.h>
 #else

-- 
2.55.0

