Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386272;
	b=vQ01epa3aCYgeFIR24lVo0TMDCgSAKhBOa7fQzLxPhKNw3nj/GhDyawtyEOl44h2TJCX
	 S9ayyxqcaqBEgu98s86ya5j/GoFl3a043gIZIrgcs0vPGflPJdwPI7ZXNX3ZTPB3QWlpN
	 KUH8NCouS4+cPMORhaHcghgbZyj5x4ZJ6i9Ks1AuCgtjcz7l4J9xxhO4uxRfVsAh4rcND
	 LgQrlVRWxmphgEuUGVtoun93EM2+ALU5VbK+VfT+gKWGSn3oHdRYzWvLklZMghbHz6B7r
	 X34MzdW5zkXhhH619mvDDBKuMwNVXo7uj8pmrcE4XbQ6gGTBGs0m2G8j770sfvjaTFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9gwW4xau+qa54BU3Cs74qFJyi4mWv+/LrpyB0aJEprE=;
	b=I6syUF/xGQ6PWaDbEu2TGVLOSNlkBWwX6vSOOVM8WcnDcSjQqcLHXKR1yNrm4/3ErNfu
	 iFqU9hJLVanltE2rR++w8Jdg/J7HJMP8H8WewxT3YTfPI6qW0d27QBDtEUMVhrT+lQ1fP
	 6vMFveeSUAH+sfji4dGWYgkFn9Fh/MtvrCc/JabbB9A6qrzcsAPyqrIzRk9gtLou1aSzc
	 dJwE7ux3WoHypg7U0Gs3sJU7GLe3wFMEfiBPb/J7kT/yDFCz3xUrqqx5kpXC5XPfkRMM2
	 v7hzP9MUQAcKj/WOS8tn73jM/EzxpYZGyAzRFiQqHqixQVOo+ySvUuZe8+v90OwccNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AWu6ROhV;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B72606A330;
	Fri,  4 Dec 2026 12:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B72606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AWu6ROhV
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BZMCs2003819;
	Fri, 4 Dec 2026 12:10:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=9gwW4x
	au+qa54BU3Cs74qFJyi4mWv+/LrpyB0aJEprE=; b=AWu6ROhVbu3/SHlAiiB7fv
	ZajCvnIk5pDJK4/+3E5GXTj7SSyQL5usJoLVRMtKy5wB9UewxiizpFGX+TuvRaoy
	4wnMBZg+d1nw4SioouOXWNB3U58a+S+7f02oaPCCC0Y3ZJwwIZRZ0koBCGh45rAu
	8y5+re3llO3mUZyK2XHR8WXAHBwkhyjcdXxJZuNPD0FUZAHsdzvFmqNd5GeGoR+B
	h36BNTCcIo/D/0AOupngM6wdhA0iqkNlKmAs1Jj69jRASdoknDgZ7ipDwM1/O09F
	I8wRuV+OfIH6pEcBfIseCMKzU9ovZM8ZAvLoAp108KuDBr0LSQTUpfbIIw6CHw8Q
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgg1d7b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:39 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJOrh1297674;
	Fri, 4 Dec 2026 12:10:39 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsjq3x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:10:39 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4CAc8t29229584
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 12:10:38 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1B44D58045;
	Fri,  4 Dec 2026 12:10:38 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F24B58052;
	Fri,  4 Dec 2026 12:10:33 +0000 (GMT)
Received: from a46lp21.lnxne.boe (unknown [9.87.84.240])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 12:10:33 +0000 (GMT)
From: Andreas Grapentin <gra@linux.ibm.com>
Date: Fri, 04 Dec 2026 13:09:21 +0100
Subject: [PATCH 09/10] KVM: s390: arm64: Enable mcck forwarding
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
Message-Id: <20261204-host-irq-v1-9-a8387ee8a380@linux.ibm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3798; i=gra@linux.ibm.com;
 h=from:subject:message-id; bh=kPB3cMVLGDumR6GgchuxqgBylh56OMd+S0OlIWI7zjA=;
 b=owEBbQKS/ZANAwAKAXUg1t0k8konAcsmYgBrEq2K0MmiaGmq9YoZx6WvAIoNe9+PpnyVlYquZ
 86T7LZXzD2JAjMEAAEKAB0WIQRrKkreGscL2VvlPix1INbdJPJKJwUCaxKtigAKCRB1INbdJPJK
 J0nKD/9Y0pxAUpkXq5kIOZDpyGJy7hNqx2Ti6FW3wps7Gw/GKB2xZQv1FZLuR3le97rHrDM8nzS
 sbRecAARCMIK8Sx3boRV4fLAqoicR+pvukFGqF1yoIkt2dmhI8Me7B7bvHW01FG9sobGI7xVPkY
 zyA0cIit+vHOMZnel+BFXiSGj1UMrgj1Ag04a3zUHgHqysQ4HEKd09mk9cHj4EIKhpaESujt5Qx
 4Wk5nuopSDc7heSXzaqJCk+fSFa2QQSbNXnP8+UjMbfY4giZDoIAkzT+h8ukgbH5Rk3DjWKn+/d
 mWVb9yieVF/oIDPApTrBR0FmA2FdypM8whXYgGcRLiy/W0asLjomDnGgLeIyAiETDfhZJFhzfub
 Y3piAkpgqMJSWBL3JCEal44nmgYFERRhX070+HvjaqcDFarHAvGrYK0ljspaZPu5essRzTgWpXc
 7SBOMzKTcVghxRKchc8V4X0/Uc9X8kxBot+ebfDtsSKy00hBGX3LGbfuGHz2t7A6mUz4WhLIjyd
 M0lAJM83Zn+f34Jk5s/itLS8I898Qy5acP5thm2DEWgwKmnlD6OvNErWXWj0f5ZD3BZNdURAn0n
 h6DszsMH3XuPMSN0YXzHyDW6bEuiPfWkvJZxkVrjXHp3G0CvogJR1CC/xjQmB8IAeOwhb5Z2mZS
 HipoaYK9hQbToNQ==
X-Developer-Key: i=gra@linux.ibm.com; a=openpgp;
 fpr=3B910193D094AA78FD974A04D8BFC37DD553D93F
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: dWYtUXUn5EuqMxx15jELNg6a6mJiVMjb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfX6To1v+/Uz/0J
 vlgerWuTweK4z3TeGL6O45eTqHdmuuoGLu8SNGCvVHwkalEv16LQEPWNNEBQ50JsqE8FXWgYoEV
 2RmHKRx4dynQLdafpLSGnyoTLoZuFRE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0OCBTYWx0ZWRfXxKtRWIsuT419
 GT1qz9/u1EFQqoD0Rr3s33m2SNqcSYVn6Pg7gnYxLFk0MPnnp9J27TMfPWJaWQKsGEKXNb/vqXm
 5uluUzqEVuUP0c6sODWWyuiVe4SYEHo8qR7iAHS7hqKx/aWD1L0NbSMisHtAvKoZkQPqFuxqPUm
 1ty3/AuQAKP47EQ+yK9Mk95V3s36VWUAq6oi6cLXmDH/5+UHmjZPDmT6OA4RUBAHMHPSIv6jMQ9
 fThUbd1rtsRY3hZkrIMAGVPD7QZv88ZaKDT7D3pjtmEEzIP/sECggwtPQDSfUsjE2xbjj4Jl63X
 NMRmLfzdyjeOKG0zSUhWCas2G4j+y+T5kwEwrFC6R4kDLP1sgJQI+RlsxAJc7ALIzgVAUT+ru0l
 d0pjZeDNMowmOl2dD6VazmWU0u3wW8HR/E3m4/dc0szKjw68fHfsJbbSji6AJpsPkL1Ezj8CT0K
 9Uvu1rUYi3Fm5R4R8Ng==
X-Authority-Analysis: v=2.4 cv=PaJqFShd c=1 sm=1 tr=0 ts=6b12adc0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=aJzod1ckHtkUgDJe0hQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: R6m5gMXXeL8k2rTIapMCVicXbEpUf776
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 malwarescore=0 phishscore=0 bulkscore=0 adultscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040048

From: Steffen Eiden <seiden@linux.ibm.com>

Register KVM callback for machine check backup info. On resume,
translate saved machine check conditions into ARM64 SError exceptions
and reinject them into the guest via kvm_inject_serror_esr().

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
---
 arch/s390/include/asm/kvm_host_arm64.h |  3 +++
 arch/s390/kvm/arm64/arm.c              | 44 ++++++++++++++++++++++++++++++++++
 arch/s390/kvm/arm64/reset.c            |  3 +++
 3 files changed, 50 insertions(+)

diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/asm/kvm_host_arm64.h
index a76e1bfc64bb..5d9487f37482 100644
--- a/arch/s390/include/asm/kvm_host_arm64.h
+++ b/arch/s390/include/asm/kvm_host_arm64.h
@@ -116,6 +116,9 @@ struct kvm_vcpu_arch {
 
 	struct kvm_s390_mmu_cache *mc;
 
+	/* Saved machine check info when mcck occurs during SAE execution */
+	struct mcck_volatile_info mcck_info;
+
 	void *debugfs_state_data;
 };
 
diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index 49e2ffcfdf22..22ed1109f7b8 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -13,8 +13,11 @@
 
 #include <asm/access-regs.h>
 #include <asm/aef.h>
+#include <asm/irq.h>
+#include <asm/nmi.h>
 
 #include <arm64/kvm_emulate.h>
+#include <arm64/esr.h>
 #include <arm64/sysreg.h>
 #include <arm64/sys_regs.h>
 
@@ -433,6 +436,42 @@ static noinstr void kvm_sae_exit_handler(unsigned long v)
 	WRITE_ONCE(vcpu->mode, OUTSIDE_GUEST_MODE);
 }
 
+static noinstr void
+kvm_sae_backup_mcck_info(void *v, struct mcck_volatile_info *mcck_info)
+{
+	struct kvm_vcpu *vcpu = v;
+
+	vcpu->arch.mcck_info = *mcck_info;
+}
+
+static u64 mci_to_esr(union mci mci)
+{
+	/* for now, as a reasonable approximation, consider any host
+	 * machine check during arm64 guest execution a fatal uncontainable
+	 * event for the arm64 guest.
+	 */
+	return ESR_ELx_AET_UEU | ESR_ELx_FSC_SERROR;
+}
+
+static void reinject_mcck(struct kvm_vcpu *vcpu)
+{
+	struct mcck_volatile_info *mcck;
+	union mci mci;
+	u64 esr;
+
+	mcck = &vcpu->arch.mcck_info;
+	mci.val = mcck->mcic;
+
+	if (!mcck->mcic)
+		return;
+
+	esr = mci_to_esr(mci);
+
+	memset(mcck, 0, sizeof(*mcck));
+
+	kvm_inject_serror_esr(vcpu, esr);
+}
+
 static noinstr void arm_vcpu_enter_exit(struct kvm_sae_block *sae_block,
 					struct kvm_vcpu *vcpu)
 {
@@ -492,6 +531,9 @@ int kvm_arch_vcpu_ioctl_run(struct kvm_vcpu *vcpu)
 		if (ret > 0)
 			ret = check_vcpu_requests(vcpu);
 
+		if (ret > 0)
+			reinject_mcck(vcpu);
+
 		vcpu->arch.sae_block.icptr = 0;
 
 		local_irq_disable();
@@ -816,6 +858,7 @@ static bool __init machine_supports_arm64_kvm(void)
 static void unregister_callbacks(void)
 {
 	kvm_s390_arm64_vcpu_exit = NULL;
+	kvm_sae_backup_mci = NULL;
 	/* wait for all possible users of the callback to quiesce */
 	synchronize_rcu();
 }
@@ -836,6 +879,7 @@ static int __init kvm_s390_arm64_init(void)
 	}
 
 	kvm_s390_arm64_vcpu_exit = kvm_sae_exit_handler;
+	kvm_sae_backup_mci = kvm_sae_backup_mcck_info;
 
 	/*
 	 *  kvm_init _must_ be the very last thing done, as this exposes
diff --git a/arch/s390/kvm/arm64/reset.c b/arch/s390/kvm/arm64/reset.c
index 2ae363f6821a..206f42ba3256 100644
--- a/arch/s390/kvm/arm64/reset.c
+++ b/arch/s390/kvm/arm64/reset.c
@@ -109,6 +109,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	vcpu_reset_cnthctl(vcpu);
 	vcpu_reset_icc(vcpu);
 
+	/* Discard any pending mcck's */
+	memset(&vcpu->arch.mcck_info, 0, sizeof(vcpu->arch.mcck_info));
+
 	if (reset_state.reset) {
 		*vcpu_pc(vcpu) = reset_state.pc;
 		vcpu_clear_flag(vcpu, PENDING_EXCEPTION);

-- 
2.55.0

