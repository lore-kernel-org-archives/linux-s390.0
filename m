Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689401;
	b=ZSF/f3DUlk5GzkHKnS1EnxcaZyNlN4Yf9K09hvXe04aIryOftjuN6/liZnUhQE8gSd3f
	 hEDaUy6UNaaTdyF0lOXLKcfRUJJsp3qoUWtaJhbSAV94USlK/Bn6INEVO8xGsqLCdd7xv
	 HI6t5ZJ4LQNGnvGTQBZ+g6/cfFJaNdEwPQ0otP1yDLuiaiwgCXHoOuuJVO8mlBBpsNrJx
	 0aGINFJAeRSX1bMex8/eSDVN5oHuwE/C8/2QeDf/eOA5MCWyL7hIJ7XG0+qcK+cwTJYRK
	 U2FGujWXmDbMk5mQYoVeZANBy2FJGQfFyLnva9F0BFHvvSXk5gkczEEZ1mtJFqNb0xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689401;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=f0qmtSkJBdeXNV7nNLTvpsi8VEKsawu7/vKIhdm0RRE=;
	b=5gbyoM+2X/reXQ1QLVdhpBBU+J4exgzZcTNEr9mBac/HVxZSNNmnL+G3pa+wGNURn7Kr
	 3eVXE+fqd0B+k/CnWVHgGf/zAQhqwx6SSdgF7SDIGTR8DA9/7diyyG9ndSHRgNinS6c0W
	 p1LxkEQGQ/7vMjsdBrXugDfSeyLiLHiT5QyS8+/Vlqe3/54Ro2h86v3snOR/l4Nfc7jlL
	 Dq66opfTzMHqJOooJDeqbdi6FJ1VguwcosA1sIkUKMe5IW6MbtFUga+Rf5Vuix4iL5IBH
	 Rem8CVhIghLqGheS/BQpSaIdkrpyS7wA9a+cW9CTKjhNUtCZP601sYlPtKp0umCgMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=antgroup.com;
	spf=pass smtp.mailfrom=antgroup.com;
	dkim=pass header.d=antgroup.com header.i=@antgroup.com header.a=rsa-sha256 header.s=default header.b="U/W2rvEm";
	arc=none smtp.remote-ip=115.124.28.170
Received: from out28-170.mail.aliyun.com (out28-170.mail.aliyun.com [115.124.28.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C959606A31F;
	Thu, 31 Dec 2026 03:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C959606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=antgroup.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=antgroup.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=antgroup.com header.i=@antgroup.com header.a=rsa-sha256 header.s=default header.b=U/W2rvEm
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=antgroup.com; s=default;
	t=1798689391; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=f0qmtSkJBdeXNV7nNLTvpsi8VEKsawu7/vKIhdm0RRE=;
	b=U/W2rvEm9wbyGrZ0jvfvORmaaCmAPMPFMT2KnYiG23I7lCMHFx3oBQTlBa6/Tj0dMtsQtj/i4gLvaQlnNgiXlut8CsghlnG77QmUhfy17mQcGAGNH2gmxYgyg3Q5P4+RoeBy7o4yVsDyU+DoMJaVloDIXpseL5J+6YJ2C7hjlkU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R801e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=houwenlong.hwl@antgroup.com;NM=1;PH=DS;RN=33;SR=0;TI=SMTPD_---.ka3505c_1798689389;
Received: from localhost(mailfrom:houwenlong.hwl@antgroup.com fp:SMTPD_---.ka3505c_1798689389 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 11:56:29 +0800
Date: Thu, 31 Dec 2026 11:56:28 +0800
From: Hou Wenlong <houwenlong.hwl@antgroup.com>
To: daejun7.park@samsung.com
Cc: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Marc Zyngier <maz@kernel.org>, David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, Shuah Khan <shuah@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Douglas Freimuth <freimuth@linux.ibm.com>,
	Marcelo Tosatti <mtosatti@redhat.com>, Avi Kivity <avi@redhat.com>,
	Dominik Dingel <dingel@linux.vnet.ibm.com>, kvm@vger.kernel.org,
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, Vivek Goyal <vgoyal@redhat.com>,
	pdaejun@gmail.com, zyr_ms@outlook.com
Subject: Re: [PATCH 0/3] KVM: Don't treat guest reads as writes in the async
 #PF worker
Message-ID: <20261231035628.GA98324@k08j02272.eu95sqa>
References: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-kvm-apf-read-faults-v1-0-6264215e2c1c@samsung.com>
User-Agent: Mutt/1.5.21 (2010-09-15)

On Wed, Dec 23, 2026 at 02:17:22AM +0900, Daejun Park via B4 Relay wrote:
> Make KVM's async #PF worker use the access type of the guest fault, on
> x86 (patch 1) and s390 (patch 2). Patch 3 is a regression test for
> patch 1.
> 
> Tested on AMD, nested, with NPT enabled and disabled: the new test, the
> reporter's program, all x86 KVM selftests and KVM-unit-tests. The same
> tests fail as on v7.4-rc5: x86/fix_hypercall_test,
> x86/svm_nested_efer_test, svm_pause_filter and, with NPT disabled,
> x86/hyperv_tlb_flush [1]. On bare metal, fix_hypercall_test passes and
> svm_pause_filter fails too.
> 
> Patch 2 is only compile tested, so a run on s390 would be welcome. With
> pfault on, guest reads of a cold MAP_PRIVATE file mapping should no
> longer add Anonymous memory to the VMM.
> 
> Vivek Goyal posted the same idea for x86 in 2020 [2].
> 
> [1] https://lore.kernel.org/kvm/bb63796e-37ad-4c88-a4cb-198bd6da65e3@redhat.com
> [2] https://lore.kernel.org/kvm/20200616214847.24482-4-vgoyal@redhat.com
> 
> ---
> Daejun Park (3):
>       KVM: Don't treat guest reads as writes in the async #PF worker
>       KVM: s390: Don't treat guest reads as writes in the async #PF worker
>       KVM: selftests: Verify the access type of faults handled by async #PF
> 
>  arch/s390/kvm/arm64/arm.h                          |   2 +-
>  arch/s390/kvm/gmap/faultin.c                       |   4 +-
>  arch/s390/kvm/s390/s390.c                          |   5 +-
>  arch/s390/kvm/s390/s390.h                          |   2 +-
>  arch/x86/kvm/mmu/mmu.c                             |   3 +-
>  include/linux/kvm_host.h                           |   4 +-
>  tools/testing/selftests/kvm/Makefile.kvm           |   1 +
>  .../selftests/kvm/x86/async_pf_access_test.c       | 112 +++++++++++++++++++++
>  virt/kvm/async_pf.c                                |   7 +-
>  9 files changed, 130 insertions(+), 10 deletions(-)
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261223-kvm-apf-read-faults-3214fac7204b
> 
> Best regards,
> -- 
> Daejun Park <daejun7.park@samsung.com>
> 
> 
>
Hi Daejun,

I ran into the same issue and was working on a fix when I saw that
you'd already posted this series.

Comparing your changes with mine, I noticed one case that the series
doesn't cover. For a read-only memslot, kvm_vcpu_gfn_to_hva() always
requests write access and thus returns KVM_HVA_ERR_RO_BAD even for a
read. As a result, KVM falls back to synchronous GUP before it can
queue the async page fault.

The patch below is my fix for read-only memslots, based on your series.
If you're planning to post a v2, could you include it in the series?
Alternatively, I can post the fix separately first if you prefer.

Thanks,
Wenlong

From: Hou Wenlong <houwenlong.hwl@antgroup.com>
Date: Thu, 31 Dec 2026 11:43:33 +0800
Subject: [PATCH] KVM: Allow async page faults on read-only memslots

The GFN-to-HVA lookup assumes write access and rejects read-only
memslots even for guest reads. Pass the GFN to kvm_setup_async_pf()
and resolve it with kvm_vcpu_gfn_to_hva_prot() instead.

Signed-off-by: Hou Wenlong <houwenlong.hwl@antgroup.com>
---
 arch/s390/kvm/s390/s390.c | 7 +++----
 arch/x86/kvm/mmu/mmu.c    | 4 +---
 include/linux/kvm_host.h  | 3 +--
 virt/kvm/async_pf.c       | 7 +++++--
 4 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index cf9e24ad5d8a..7b572fe070b9 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4497,8 +4497,8 @@ bool
kvm_arch_can_dequeue_async_page_present(struct kvm_vcpu *vcpu)
 
 bool kvm_arch_setup_async_pf(struct kvm_vcpu *vcpu, bool write)
 {
-	hva_t hva;
 	struct kvm_arch_async_pf arch;
+	gfn_t gfn;
 
 	if (vcpu->arch.pfault_token == KVM_S390_PFAULT_TOKEN_INVALID)
 		return false;
@@ -4514,12 +4514,11 @@ bool kvm_arch_setup_async_pf(struct kvm_vcpu
*vcpu, bool write)
 	if (!pfault_enabled(vcpu->arch.gmap))
 		return false;
 
-	hva = gfn_to_hva(vcpu->kvm, current->thread.gmap_teid.addr);
+	gfn = current->thread.gmap_teid.addr;
 	if (read_guest_real(vcpu, vcpu->arch.pfault_token,
&arch.pfault_token, 8))
 		return false;
 
-	return kvm_setup_async_pf(vcpu, current->thread.gmap_teid.addr *
	PAGE_SIZE, hva,
-				  write, &arch);
+	return kvm_setup_async_pf(vcpu, gfn * PAGE_SIZE, gfn, write,
&arch);
 }
 
 static int vcpu_pre_run(struct kvm_vcpu *vcpu)
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index abb394498293..f82c62ac9f9c 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -4713,9 +4713,7 @@ static bool kvm_arch_setup_async_pf(struct
kvm_vcpu *vcpu,
 	else
 		arch.cr3 = kvm_mmu_get_guest_pgd(vcpu,
vcpu->arch.mmu->w);
 
-	return kvm_setup_async_pf(vcpu, fault->addr,
-				  kvm_vcpu_gfn_to_hva(vcpu, fault->gfn),
-				  fault->write, &arch);
+	return kvm_setup_async_pf(vcpu, fault->addr, fault->gfn,
fault->write, &arch);
 }
 
 static void kvm_mmu_finish_page_fault(struct kvm_vcpu *vcpu,
diff --git a/include/linux/kvm_host.h b/include/linux/kvm_host.h
index 1288ece2219a..6a472cf4c589 100644
--- a/include/linux/kvm_host.h
+++ b/include/linux/kvm_host.h
@@ -254,8 +254,7 @@ struct kvm_async_pf {
 void kvm_clear_async_pf_completion_queue(struct kvm_vcpu *vcpu);
 void kvm_check_async_pf_completion(struct kvm_vcpu *vcpu);
 bool kvm_setup_async_pf(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
-			unsigned long hva, bool write,
-			struct kvm_arch_async_pf *arch);
+			gfn_t gfn, bool write, struct kvm_arch_async_pf
*arch);
 int kvm_async_pf_wakeup_all(struct kvm_vcpu *vcpu);
 #endif
 
diff --git a/virt/kvm/async_pf.c b/virt/kvm/async_pf.c
index 5faedac52e9c..e11f4e5947a3 100644
--- a/virt/kvm/async_pf.c
+++ b/virt/kvm/async_pf.c
@@ -181,14 +181,17 @@ void kvm_check_async_pf_completion(struct kvm_vcpu
*vcpu)
  * success, 'false' on failure (page fault has to be handled
  * synchronously).
  */
 bool kvm_setup_async_pf(struct kvm_vcpu *vcpu, gpa_t cr2_or_gpa,
-			unsigned long hva, bool write,
-			struct kvm_arch_async_pf *arch)
+			gfn_t gfn, bool write, struct kvm_arch_async_pf
*arch)
 {
 	struct kvm_async_pf *work;
+	unsigned long hva;
 
 	if (vcpu->async_pf.queued >= ASYNC_PF_PER_VCPU)
 		return false;
 
+	/* A read fault can target a read-only memslot. */
+	hva = kvm_vcpu_gfn_to_hva_prot(vcpu, gfn, NULL);
+
 	/* Arch specific code should not do async PF in this case */
 	if (unlikely(kvm_is_error_hva(hva)))
 		return false;

base-commit: d79294f532b110fb4cfaa34344084d40dea9a571
-- 
2.43.7
