Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220763;
	b=dgubxxB0VpUyHe8Q2xL7enKSxZKn5qCbvcZ2M0NfF7QzFC+5AKx6fQiVbZzyElNOLW1Y
	 9maX/PRwXi5OmiRwdu3QyKkoT661zc8qFo0fzXGoI088gl7jOconlxZXbkWvwahZS3tOD
	 OCI8umOZkDkY2dy2HcnCwEcOMUg2P6gTkgd9TcjK49G3mHda+aEJ3o7bQaDWwh8QUxrWw
	 xmFh0clL0pLQFa9fyoIwbbszbE+qViq2IGJNS64awWl0mAXkTtdtzT+ssd9WrScpJAbOn
	 O15q5RxgyxKRATPfOr/669OhAz/pym5sYRphZTtSuKlEstoBmtaq2Q6YnRElh8WXQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j6NBoafzu9yAfujv4TufaAYYmXQjBOGviDcmFfVJ91g=;
	b=4Hy3e8meme8K22QeXkSacyIkxE5Vom6znK1q/Mmx84W7/CvqU2Lmfa3y2Fz4axk88RKY
	 ZtuxjF547joujTpAlIB+mYJHJM7PatZ/oknujSgkrtHHr72znyT/VEjThvKYYpyI8L8Hy
	 eHyfu3RZqgGka9EVw2FxAipPiPm7U8aBe4PQjO76hR6zdU+6xzKnulaieTvg2yHH4gU9K
	 K7KetmBqRf0VBVNCMpNEBs84qlut+QoJfIljN3EfMYgtdRsvokilOOPizRO26GvK/sUAb
	 QsRHVojyA6yZHcMslbYqwcQ7HfJbiLSe8jATpEBf+5dTnx5L+ExC62okEkPF5tjwgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NhO0JCr6;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20D9606A689;
	Wed,  2 Dec 2026 14:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20D9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NhO0JCr6
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2AM55q233256;
	Wed, 2 Dec 2026 14:12:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=j6NBoa
	fzu9yAfujv4TufaAYYmXQjBOGviDcmFfVJ91g=; b=NhO0JCr6jPegLyiiE1qgXw
	T5l52OjbAN3gXnw4MhG9pUmaQeb2pTg7Zm1kxguK3XsrxLik94SnmhrWnsDyYX7W
	ZsY6fs5QHJDiZsiGYXHO691B5tHO3BLpmSDFkEnDQriNOIoxCZW4JPrkUxaLl6rz
	bX5OAcyw1yOZt0WDAww9n2bZN7PUYsIuCGk60AalTbpWxgY3OBB7hkGPRSFN+QfI
	wJkaGvJBIGvJOhvyRp1udmDuGVy2HHrHobVcZi6Cqrzi6qkvco2ECcgczui1nm2e
	6uyu/HvlYPwNXZ3pJD3eJtwDdoH47MPQw5ANgrcqD7zwtHlRp5w6jBFLGUDOEIzA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku9x9y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:09 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BRAZL4173548;
	Wed, 2 Dec 2026 14:12:08 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j9u5fwh9j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 14:12:08 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (smtpav03.fra02v.mail.ibm.com [10.20.54.102])
	by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B2EC5To42860858
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 2 Dec 2026 14:12:05 GMT
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E18E12004B;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
Received: from smtpav03.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9326C20043;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
Received: from a46lp73.lnxne.boe (unknown [9.87.84.240])
	by smtpav03.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  2 Dec 2026 14:12:04 +0000 (GMT)
From: Steffen Eiden <seiden@linux.ibm.com>
Date: Wed, 02 Dec 2026 15:11:44 +0100
Subject: [PATCH 06/12] KVM: s390: arm64: Use mpstate for guests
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
Message-Id: <20261202-smccc-v1-6-48340e2737b6@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
In-Reply-To: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
        Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org, Steffen Eiden <seiden@linux.ibm.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b102739 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=DXJ5WdpUgueHeyp4ivoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX9hW/GuykrL8D
 8dtHX4G/UZLugifeNCo+wrswTHrrRMtjjRZytzz9n/qqsWB4PWKJ5LPGTvJLsXKgns2T70hMube
 emBnvaIn4erjlkYYCAX74PUHaX+lwrFBAFTyJkHrOLAnFWd2foAupQOZFJQjRjOcY98AdDJWFzU
 ztJ/2MPsPGi/rWdxTm2qb0Map8uGpNezmCIaITHnTIckOZuEfYB+CbvWIN44FDbeLd9zEBaGX30
 R9b8/JwNqZQ+eXDMkeILDUwrnqhCfZhNVohUwn79Be9RXCW+9jK4GOAYs1G3OX+DhVeA1ArIExl
 H+YaYr5w+ohMKT6Zf3wo1nTbhR0Dso+703yAmubFsB12tbZWVv7MdpyNwTF6Esfui2Fqy92a7z1
 UfgCgP/mLQ4zmyJ56G3eq6vGynQJF92Cu/7xQIqkPymzBPsWHB/qBRwikYDBFGQ6dldbK5fHPHt
 CC6ZG7EXtfi+HNnpUjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX+ae1U0ldQf8u
 Ct9LV7fCP2YMIpthg/IlRMxYG3XEQwajTtpShrrL50ywDtBMPZ2ABB/znTQKnwc/heZm0iuahFq
 Kl4wnha6O/Tvg5E/1CJYDivOBYg8CDY=
X-Proofpoint-ORIG-GUID: dahhBPDfKMzz9UPfBFjLw9hVGLoq8nKw
X-Proofpoint-GUID: dahhBPDfKMzz9UPfBFjLw9hVGLoq8nKw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020056

Implement the necessary plumbing to manage the mp state of an arm64
guest.

Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>
---
 arch/s390/include/asm/kvm_host_arm64.h |  3 ++-
 arch/s390/kvm/arm64/arm.c              | 37 ++++++++++++++++++++++++++++++++--
 2 files changed, 37 insertions(+), 3 deletions(-)

diff --git a/arch/s390/include/asm/kvm_host_arm64.h b/arch/s390/include/asm/kvm_host_arm64.h
index 3d9284e1c511..cdaf8c3a0d47 100644
--- a/arch/s390/include/asm/kvm_host_arm64.h
+++ b/arch/s390/include/asm/kvm_host_arm64.h
@@ -37,7 +37,8 @@ bool cpus_have_final_cap(unsigned int num);
 #define KVM_S390_ARM64_IMPL_FEATURES (			\
 	 BIT(KVM_ARM_VCPU_PTRAUTH_ADDRESS)	|	\
 	 BIT(KVM_ARM_VCPU_PTRAUTH_GENERIC)	|	\
-	 BIT(KVM_ARM_VCPU_SVE)				\
+	 BIT(KVM_ARM_VCPU_SVE)			|	\
+	 BIT(KVM_ARM_VCPU_POWER_OFF)			\
 )
 #define KVM_HALT_POLL_NS_DEFAULT 50000
 
diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
index 61f0078e82d1..483f29665524 100644
--- a/arch/s390/kvm/arm64/arm.c
+++ b/arch/s390/kvm/arm64/arm.c
@@ -52,6 +52,7 @@ int kvm_vm_ioctl_check_extension(struct kvm *kvm, long ext)
 	case KVM_CAP_IOEVENTFD:
 	case KVM_CAP_PRE_FAULT_MEMORY:
 	case KVM_CAP_ONE_REG:
+	case KVM_CAP_MP_STATE:
 		ret = 1;
 		break;
 	case KVM_CAP_ARM_SVE:
@@ -175,6 +176,7 @@ long kvm_arch_dev_ioctl(struct file *filp,
 
 void kvm_arch_destroy_vm(struct kvm *kvm)
 {
+	kvm_destroy_mpidr_data(kvm);
 	kvm_destroy_vcpus(kvm);
 	debug_unregister(kvm->arch.dbf);
 	kvm->arch.gmap = gmap_put(kvm->arch.gmap);
@@ -212,6 +214,7 @@ int kvm_arch_vcpu_create(struct kvm_vcpu *vcpu)
 	sae_block->save_area = virt_to_phys(save_area);
 	sae_block->gpto = vcpu->kvm->arch.epd;
 
+	kvm_destroy_mpidr_data(vcpu->kvm);
 	VM_EVENT(vcpu->kvm, 3,
 		 "create cpu %d at 0x%p, sae block at 0x%p, satellite at 0x%p",
 		 vcpu->vcpu_id, vcpu, &vcpu->arch.sae_block,
@@ -267,7 +270,25 @@ int kvm_arch_vcpu_ioctl_get_mpstate(struct kvm_vcpu *vcpu,
 int kvm_arch_vcpu_ioctl_set_mpstate(struct kvm_vcpu *vcpu,
 				    struct kvm_mp_state *mp_state)
 {
-	return -EINVAL;
+	int ret = 0;
+
+	scoped_guard(spinlock, &vcpu->arch.mp_state_lock) {
+		switch (mp_state->mp_state) {
+		case KVM_MP_STATE_RUNNABLE:
+			WRITE_ONCE(vcpu->arch.mp_state, *mp_state);
+			break;
+		case KVM_MP_STATE_STOPPED:
+			__kvm_arm_vcpu_power_off(vcpu, KVM_MP_STATE_STOPPED);
+			break;
+		case KVM_MP_STATE_SUSPENDED:
+			kvm_arm_vcpu_suspend(vcpu);
+			break;
+		default:
+			ret = -EINVAL;
+		}
+	}
+
+	return ret;
 }
 
 int kvm_arch_vcpu_runnable(struct kvm_vcpu *vcpu)
@@ -309,6 +330,8 @@ int kvm_arch_vcpu_run_pid_change(struct kvm_vcpu *vcpu)
 	if (likely(READ_ONCE(vcpu->pid)))
 		return 0;
 
+	kvm_init_mpidr_data(kvm);
+
 	ret = kvm_vcpu_finalize_sys_regs(vcpu);
 	if (ret)
 		return ret;
@@ -403,16 +426,26 @@ static int kvm_arch_vcpu_ioctl_vcpu_init(struct kvm_vcpu *vcpu,
 {
 	struct kvm_sae_save_area *save_area = &vcpu->arch.save_area;
 	struct kvm_sae_block *sae_block = &vcpu->arch.sae_block;
+	bool power_off = false;
 	int ret;
 
 	sae_block->save_area = virt_to_phys(save_area);
 
+	/* Limit KVM_ARM_VCPU_POWER_OFF's scope to a single KVM_ARM_VCPU_INIT call */
+	if (init->features[0] & BIT(KVM_ARM_VCPU_POWER_OFF)) {
+		init->features[0] &= ~BIT(KVM_ARM_VCPU_POWER_OFF);
+		power_off = true;
+	}
+
 	ret = kvm_vcpu_set_target(vcpu, init);
 	if (ret)
 		return ret;
 
 	scoped_guard(spinlock, &vcpu->arch.mp_state_lock) {
-		WRITE_ONCE(vcpu->arch.mp_state.mp_state, KVM_MP_STATE_RUNNABLE);
+		if (power_off)
+			__kvm_arm_vcpu_power_off(vcpu, KVM_MP_STATE_STOPPED);
+		else
+			WRITE_ONCE(vcpu->arch.mp_state.mp_state, KVM_MP_STATE_RUNNABLE);
 	}
 
 	return 0;

-- 
2.56.1

