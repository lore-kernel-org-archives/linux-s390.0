Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959845;
	b=O4kPUjG5OcExr2Kv3YlecAahz3hYHtCIHL57iBFk3cqnuDfALZdow9rwk+fDB1K7tRTa
	 6qaEmzBw05sr7rTBNA/AG55JszUwjyrV+KipPsH0+uyEVj83ldfd0zF0qpbmaKPvxnmtw
	 uxg7kTQy7YSc7F/IjNNivteSNoyTkB8UfniYuGPlrmiuiRNaiMUnxRTkWo9+gr0Y03TLU
	 FMKK82y8t70kguNddUwcjd0ra+3+IOe7AqybdZcSuFgmExXWZJ2rKvXSEGqFLqXTH2UFW
	 u8n6szcAVLDKeC/QTmi6u7Y9YZ7egqYoFKLjWvmLtslgqlx5sBrFaVWDAr2e5eGMH7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959845;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yn9+F2PY/bOZbcglGIhcKgbdrosBCR0JXNGzIIvJ4W0=;
	b=zTn/PqXH3ky6uZGmur0qOLkuvePWJg0Mq6d69x4kixyZO0H2u2+S7TqkxhMUBFkMFluO
	 n0228R9/GQkds1csNjqoHg1TgJVkGwcT1w2Ff0lvZ6T6In4ej8kaxNQpe1sqTkgiWOtaf
	 1BBbZDd9NxC01E8dzhcuuOYfa7MU/v0LyefyP3H93Cm/iPhdkM0XvmpMNOo4k5FVO+N08
	 kcpZ8YUpoZUgokL223+xoller615zUSBCa1TjAGMMyIPdMUTjA8AnAFh17YOtBj2DEu+9
	 ja5/j1G8kSkVZGLMQJk8FmEqQEIudip69Sdg24UkpGA0RaFDOmI++ap+m1MZzZwWvKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L4j/VQU6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF3A606A33D;
	Tue, 22 Dec 2026 17:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4j/VQU6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797959844;
	b=0+vOrU9pJ2n/gu1I/0eRPYwJfa4vspfbas3NGxYAhr12eXb0zpIo841HqEHn58dqsdd3
	 /875HonUi8ja6mHVXlfEkZnF51js7Pod258WdAbwADTf92glO2gB+Pq484lRh+FM+pgE2
	 ZMaFsH1Y/ej9/2kWeoBki1uJm9aml93nYMNXM3QBDS1+ZCcT5MBQmLH9zomtRQ7GmjVI5
	 FozHSxxJAVP1LzzJySP6eI2fnun12lusLd+wpMy3Xux/l5VW7ehhizRTs6ACTE6Np/bGj
	 kLhfBpeve7w10/qWOh1xvMHze2RhrQ4xgPZRuvLoWMi5+kKhfNUUJkBtgmKF31jPVXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797959844;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yn9+F2PY/bOZbcglGIhcKgbdrosBCR0JXNGzIIvJ4W0=;
	b=Ff7Xcjx12Jr8n6fVg3fsGmQouE4w5u06LYnrWnL42SbAQnOBxU/PeOgVBiXp0/17/Lsi
	 s3fmbe4uAldLkrnvyZ/QCkPo+7YBMOqU5yrariTfe01CUEdF0Z1TAj4Vi6oa7UrnQSDOz
	 +whSdSwi1vwtA4zGhXzniERjh2Mn+fW7kayYQOcYDCCLIsWbYuC7UixTJKefexyLYw8iH
	 /4lKduORM88r8OqgB0PSAlzGAaQr2skyZWIDNTHhVBVODDXirXtFpNBjuE1tkpb0thW6X
	 eN/Uk9T0iM2cF1zKlxRKfbkuy2Z4kejiN2/wYRO2xxcqXXPkTuWFJGudjP3fhc7ZTkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D64071F000DB;
	Tue, 22 Dec 2026 17:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959844;
	bh=yn9+F2PY/bOZbcglGIhcKgbdrosBCR0JXNGzIIvJ4W0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L4j/VQU6Jby2RXWEluYZBjl0PpHAWxNfxh+w8ubGVNbAUdnQXgZoId6Q/cHLiDIC7
	 dcWyYuJVxwj3DcgikSsOUE968mR+XPwpZQnh0whN1syPxCOPKGt6UZWEcxGrxVGnPq
	 EqJRwJRQX/L3QRROv2KLVH6hvbwR0Tmjzk/2jvLJ+dV/iXp7pgyF7T85/JE6ysB6bn
	 eASTnOR0VGa9Yahwtb6sgCpfeZRZQzlJYdTc/ia0tUuHRaJDowm85u1rAwoN8vBC8c
	 2BA2CeMit5oM+k91oAGcuTMBojffffpA2d+RVMzqEGg1C4fVsss7cbTqbF67cIGA1z
	 YFERAiCPsUSAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 608E0569B6;
	Tue, 22 Dec 2026 17:17:23 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 02:17:23 +0900
Subject: [PATCH 1/3] KVM: Don't treat guest reads as writes in the async
 #PF worker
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
Message-Id: <20261223-kvm-apf-read-faults-v1-1-6264215e2c1c@samsung.com>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
In-Reply-To: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Janosch Frank <frankja@linux.ibm.com>, 
 Claudio Imbrenda <imbrenda@linux.ibm.com>
Cc: Steffen Eiden <seiden@linux.ibm.com>, 
 Andreas Grapentin <gra@linux.ibm.com>, Marc Zyngier <maz@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Heiko Carstens <hca@linux.ibm.com>, 
 Vasily Gorbik <gor@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>, 
 Nina Schoetterl-Glausch <nsg@linux.ibm.com>, 
 Douglas Freimuth <freimuth@linux.ibm.com>, 
 Marcelo Tosatti <mtosatti@redhat.com>, Avi Kivity <avi@redhat.com>, 
 Dominik Dingel <dingel@linux.vnet.ibm.com>, kvm@vger.kernel.org, 
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Vivek Goyal <vgoyal@redhat.com>, 
 pdaejun@gmail.com, zyr_ms@outlook.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797959842; l=4292;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=PVJGhtWWSyHGALctZXAjkvwt1NdQ2gTYPV2QtcE9umI=;
 b=Tx9EiY2uHyug91hJuStEssq0nLBESP11jKKHnPNU6UgPpFd9HYJGDfwQtA6897v2RsfjPI0np
 +/VcDYrtrDiCkNswfWRWHk/4PhnIN+hJEIJr979CEW63UYbCgyWOH7K
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Pass the access type of the guest fault to the async #PF worker. Use
FOLL_WRITE only if the guest is writing, as KVM's synchronous path does.
s390 keeps passing true for now.

With FOLL_WRITE, a guest read breaks CoW of a MAP_PRIVATE file mapping,
e.g. of a VM snapshot, and dirties the page of a MAP_SHARED one.

A guest write after such a read may now fault once more, as it already
does after a synchronous read.

Fixes: 612819c3c6e6 ("KVM: propagate fault r/w information to gup(), allow read-only memory")
Reported-by: zyr_ms@outlook.com
Link: https://bugzilla.kernel.org/show_bug.cgi?id=222414
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 arch/s390/kvm/s390/s390.c | 3 ++-
 arch/x86/kvm/mmu/mmu.c    | 3 ++-
 include/linux/kvm_host.h  | 4 +++-
 virt/kvm/async_pf.c       | 7 +++++--
 4 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index 9900a1a1c148..f70c36c1e7d3 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4518,7 +4518,8 @@ bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu)
 	if (read_guest_real(vcpu, vcpu->arch.pfault_token, &arch.pfault_token, 8))
 		return false;
 
-	return kvm_setup_async_pf(vcpu, current->thread.gmap_teid.addr * PAGE_SIZE, hva, &arch);
+	return kvm_setup_async_pf(vcpu, current->thread.gmap_teid.addr * PAGE_SIZE, hva,
+				  true, &arch);
 }
 
 static int vcpu_pre_run(struct kvm_vcpu *vcpu)
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index b122061b1fab..9dc94dd4ed18 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -4675,7 +4675,8 @@ static bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu,
 		arch.cr3 = kvm_mmu_get_guest_pgd(vcpu, vcpu->arch.mmu->w);
 
 	return kvm_setup_async_pf(vcpu, fault->addr,
-				  kvm_vcpu_gfn_to_hva(vcpu, fault->gfn), &arch);
+				  kvm_vcpu_gfn_to_hva(vcpu, fault->gfn),
+				  fault->write, &arch);
 }
 
 static void kvm_mmu_finish_page_fault(struct kvm_vcpu *vcpu,
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index fe300a22ab0f..5dcd2bf0b4ee 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -246,6 +246,7 @@ struct kvm_async_pf {
 	gpa_t cr2_or_gpa;
 	unsigned long addr;
 	struct kvm_arch_async_pf arch;
+	bool write;
 	bool   wakeup_all;
 	bool notpresent_injected;
 };
@@ -253,7 +254,8 @@ struct kvm_async_pf {
 void kvm_clear_async_pf_completion_queue(struct kvm_vcpu *vcpu);
 void kvm_check_async_pf_completion(struct kvm_vcpu *vcpu);
 bool kvm_setup_async_pf(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
-			unsigned long hva, struct kvm_arch_async_pf *arch);
+			unsigned long hva, bool write,
+			struct kvm_arch_async_pf *arch);
 int kvm_async_pf_wakeup_all(struct kvm_vcpu *vcpu);
 #endif
 
diff --git a/virt/kvm/async_pf.c b/virt/kvm/async_pf.c
index 6b3b6353cb9d..5faedac52e9c 100644
--- a/virt/kvm/async_pf.c
+++ b/virt/kvm/async_pf.c
@@ -52,6 +52,7 @@ static void async_pf_execute(struct work_struct *work)
 	struct kvm_vcpu *vcpu = apf->vcpu;
 	struct mm_struct *mm = vcpu->kvm->mm;
 	unsigned long addr = apf->addr;
+	unsigned int foll = apf->write ? FOLL_WRITE : 0;
 	gpa_t cr2_or_gpa = apf->cr2_or_gpa;
 	int locked = 1;
 	bool first;
@@ -67,7 +68,7 @@ static void async_pf_execute(struct work_struct *work)
 	 */
 	if (mmget_not_zero(mm)) {
 		mmap_read_lock(mm);
-		get_user_pages_remote(mm, addr, 1, FOLL_WRITE, NULL, &locked);
+		get_user_pages_remote(mm, addr, 1, foll, NULL, &locked);
 		if (locked)
 			mmap_read_unlock(mm);
 		mmput(mm);
@@ -180,7 +181,8 @@ void kvm_check_async_pf_completion(struct kvm_vcpu *vcpu)
  * success, 'false' on failure (page fault has to be handled synchronously).
  */
 bool kvm_setup_async_pf(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
-			unsigned long hva, struct kvm_arch_async_pf *arch)
+			unsigned long hva, bool write,
+			struct kvm_arch_async_pf *arch)
 {
 	struct kvm_async_pf *work;
 
@@ -203,6 +205,7 @@ bool kvm_setup_async_pf(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
 	work->vcpu = vcpu;
 	work->cr2_or_gpa = cr2_or_gpa;
 	work->addr = hva;
+	work->write = write;
 	work->arch = *arch;
 
 	INIT_WORK(&work->work, async_pf_execute);

-- 
2.43.0


