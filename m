Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797959845;
	b=Udfefgy531MjB+EsIn+9qTLHtX3Q0ycz8mlPhN+cti4xNWilOfv8jc77ZeS2PLywoPK4
	 LguIrIB1IyjFgmSnQSG3VRE1sMKXiP38he34iDJFCV1x8GQDKBEDsLoo7DL9TDOZ4lmpx
	 gyT/o6s+EAP2ehUyWm08P35SDiNRq0dVwQA/Krbz+XA6tzZCYJpWuDVZcJxhojO7hz8+W
	 6zh06BoqGm2l2Ox8vv5zl6q/zWpp2P7vI1ydqS5+tbn766RkXoNHt7DTvTCKieY6aK7T0
	 YQDk31qd1YqllsZwtyqz0zDGkHL3ZuzGuerivml3blRKrOPpIAx0tDwrQHMk87wMnZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959845;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7ZZ0eb584XxKQsVBdg+0qweuWXTv1iONz61so7YnI1c=;
	b=L1uDxoh3ws4Wl7jkYm55mvN7HksfrZ0sM1Rmtq+AXILoBF06xuKDYQK4DHdFTRtfYXFC
	 emA4bEp5gpv6Atn9FKwFfdA2xYn8PBKn/ZOgMd8tg/kxBO7XcBHehoCY79cRd3kzYXmxC
	 SjaErX04AM4cwjS4ru9XjgSdcXr1uxSpTHAIA9E3KWGpw8GoZ0lR1+zd028I6gYiUovNh
	 AEyqXliocX4rXsB+wYFT1IGmP+km0M8eGnEMeSP2dKLXKUdkFpc8HpjQguP9GuwZOECZl
	 kjfcK5aquGrOyoqC5WIXX8n/z82mCVRcPIO90Opq9+luF0pfdSK7v5sMBbEi2MBto1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0ZLjZsA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10698606A33F;
	Tue, 22 Dec 2026 17:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0ZLjZsA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797959844;
	b=Ew6bkdejvpoDyXTD1+xeVUGuCq/cRQavDtvn7RUfHcFPq5OCe/AescdF5fXJtzCpRoH8
	 Ejuk68FXuIsrnQbiSVsYPAHqIMaXOQJ/75tTDrW1UHgMaCbbZg+j+uR8XijEYWlscgtR5
	 i2kCsj6sHyxnr9I8q2UIbdFMGjKGJ24MvqEdNTGu5z1gVGD1Z9/2tS5WhbN1cIIhX9giI
	 3o8ENwWvA0I8HAW/11vJyAMsv51dliB8XQTr9wFsr4p1hVuMnSXwp+CfYE+HTpqBy1jgt
	 kHQhTOTFkekgXELCR++LGNS4Dj1OWrBM7DAGhp4zjJVhC6JCnxZ2y6Ec3IDB52aTaWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797959844;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7ZZ0eb584XxKQsVBdg+0qweuWXTv1iONz61so7YnI1c=;
	b=EcIwkRFHI7krxhLsw0vjR15boXg6RzbgMMz8PZThUFSSRFdSv5Q/hmN4Lo86V88U/NGm
	 xxDU6fy21VNuY+FrG0GgLPysKFzN1WORWdXnm8IgXEV1iAtuMuMt2tJYKQSaS7yFRGXd/
	 MRg3C+SZ9fdDU16ahOoG/uPh3eRw5+lzBZBJ/uPmTynSWvMxoskjLVdJOQc8OcHJstVox
	 GPDJuws0emyJFERCpXBrAi1nXaOBGZJzKktqe79r9iVbFi1osdMMDGBB0izhsSVCuJq1w
	 qYH+CG/FHH/hP12RutywLEy9I9KW2RMKI4iagRBvufxlIqkosTGfki62zhmipyyGJ+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 221F71F000D9;
	Tue, 22 Dec 2026 17:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959844;
	bh=7ZZ0eb584XxKQsVBdg+0qweuWXTv1iONz61so7YnI1c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W0ZLjZsAvyxJMi1asdYpjp9S9/QGixDNOYUweSMhYL1Ri4GFrNn5p+xJeqqBl2qZR
	 xq+cX1llcrQD8h1M2H4T/UmD+z6JB8F5CQJCkGIPdNW6U/PlZBbf5odqkE5SzIlSIG
	 zcN1y0bhWoENJXGMVnDiEi/pc4gSEAzoGvKokbSd08qk+SqagLnsA02sEQvbL2v1lh
	 mtXXQSmwrIxFX4cvuKAKH32wlUkU/33TxCE4zz2qNNikruAncsK8BX2yS1DSRCVItb
	 eMctwOpk+FUTZakiS4u2vTr56btORkrPtrU7SkWA6VyscZOqxCTzsb6ljLEtg9zaD1
	 Q4eqRU86hPdyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A03A256A1A;
	Tue, 22 Dec 2026 17:17:23 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Wed, 23 Dec 2026 02:17:24 +0900
Subject: [PATCH 2/3] KVM: s390: Don't treat guest reads as writes in the
 async #PF worker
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
Message-Id: <20261223-kvm-apf-read-faults-v1-2-6264215e2c1c@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797959842; l=3469;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=MzxIJcBSoBJnnWj9xehIJEG1p/do/vQJzg+Ypdh6g5I=;
 b=LsSBwWENgdtkHugR13BIr2i31VRo6e59FR3oLM60bxNPXadw9GQLml8YBHQcxgQnRopzmJUMj
 Zn6EABr0pOjCEavP8W/ABFJ/ZFpLtlxAAdFKfViLmsPVG5bhGHQbfnJ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Pass the access type of the guest fault to the async #PF worker. The
worker still uses FOLL_WRITE for every fault of an s390 guest, so a guest
read can break CoW or dirty a page of a file mapping.

If KVM resolves the same fault synchronously, e.g. with pfault off, the
read is already only a read fault in the host.

Fixes: 3c038e6be0e2 ("KVM: async_pf: Async page fault support on s390")
Reported-by: zyr_ms@outlook.com
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222414
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 arch/s390/kvm/arm64/arm.h    | 2 +-
 arch/s390/kvm/gmap/faultin.c | 4 ++--
 arch/s390/kvm/s390/s390.c    | 4 ++--
 arch/s390/kvm/s390/s390.h    | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/s390/kvm/arm64/arm.h b/arch/s390/kvm/arm64/arm.h
index 760230685ca1..b45effde69d4 100644
--- a/arch/s390/kvm/arm64/arm.h
+++ b/arch/s390/kvm/arm64/arm.h
@@ -40,7 +40,7 @@ static __always_inline int kvm_s390_is_migration_mode(struct kvm *kvm)
 	return false;
 }
 
-static __always_inline bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu)
+static __always_inline bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu, bool write)
 {
 	return false;
 }
diff --git a/arch/s390/kvm/gmap/faultin.c b/arch/s390/kvm/gmap/faultin.c
index 2e93bd563d5c..6c826d6776e2 100644
--- a/arch/s390/kvm/gmap/faultin.c
+++ b/arch/s390/kvm/gmap/faultin.c
@@ -16,7 +16,7 @@
 #include "s390.h"
 #endif
 
-bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu);
+bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu, bool write);
 #define CREATE_TRACE_POINTS
 #include "trace_gmap.h"
 
@@ -86,7 +86,7 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 			if (unlikely(!vcpu))
 				return -EINVAL;
 			trace_kvm_s390_major_guest_pfault(vcpu);
-			if (kvm_arch_setup_async_pf(vcpu))
+			if (kvm_arch_setup_async_pf(vcpu, foll & FOLL_WRITE))
 				return 0;
 			vcpu->stat.pfault_sync++;
 			/* Could not setup async pfault, try again synchronously. */
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index f70c36c1e7d3..6d15325b78f7 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4495,7 +4495,7 @@ bool kvm_arch_can_dequeue_async_page_present(struct kvm_vcpu *vcpu)
 	return true;
 }
 
-bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu)
+bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu, bool write)
 {
 	hva_t hva;
 	struct kvm_arch_async_pf arch;
@@ -4519,7 +4519,7 @@ bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu)
 		return false;
 
 	return kvm_setup_async_pf(vcpu, current->thread.gmap_teid.addr * PAGE_SIZE, hva,
-				  true, &arch);
+				  write, &arch);
 }
 
 static int vcpu_pre_run(struct kvm_vcpu *vcpu)
diff --git a/arch/s390/kvm/s390/s390.h b/arch/s390/kvm/s390/s390.h
index 9ed1af5583e3..47480ccdbbe2 100644
--- a/arch/s390/kvm/s390/s390.h
+++ b/arch/s390/kvm/s390/s390.h
@@ -472,7 +472,7 @@ int kvm_s390_cpus_from_pv(struct kvm *kvm, u16 *rc, u16 *rrc);
 int __kvm_s390_mprotect_many(struct gmap *gmap, gpa_t gpa, u8 npages, unsigned int prot,
 			     unsigned long bits);
 
-bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu);
+bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu, bool write);
 void kvm_s390_update_cmma_dirty(struct kvm *kvm, const struct kvm_memory_slot *old);
 int kvm_s390_vm_stop_migration(struct kvm *kvm);
 

-- 
2.43.0


