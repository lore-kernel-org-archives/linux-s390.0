Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862778;
	b=aQD3OIK/rGb3Bi3udBsWHzarjdW5hPJBTy9FIwkKiORH4dweCRW+VEaFDghgFOsUIFe4
	 DWcC7f5XuXyeW8GoRdzXkzONi5oFkFU1PWjP+XF69W82NiNvufQiGCEnZ0Eoabtcy4qOO
	 ogEpGAX8H5dCjlYO4kCpg3S+luiy4OMbUpnc7JKZCJmEWv75p9AYbYsR6c4rLqNE5igdb
	 nAhMq7AGa4CxDWSJLMtJrNMvqIW8dhuBFXqu5QL2N6/WyL0BhF/OiD6SLiGe/t4QCT9xl
	 1Fk0RSkBwEhgT4vKOjy6LGOca/kovjLLQQ8i7eKuiwkfJzlSzbqJFjyP6QodEOfv4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
	b=f6YT8p1UoxiMyYoC5x7WQMGSZ3SiZrpiRQtHob5NxifaiCNbf1kuWKFW8TBKjFuJOmTv
	 pCyOiBxppXDPwc9Ujbg0C9UV+B3OBmKUWz5Y5GblEH9SopgVP6AbTJqKpD1ivgjNjX8dv
	 3CIv/NpXPc9O8H5pqdXZz91nRVOYqR2aOB64NLbQEtRBhdbVbm0FhB0LYOHCG/PICoNiL
	 PsjI93tfXmBBG4XIzKQJRxigSXyJT6eVVZElP4FWT0PW4aRh55ESB/NNImIbanENejjRS
	 Cu5/7j50EgCjuKoaNVdOprh5iVP9TnAe2kDse+eoM6cSqZKLv9OwxUVdE/GM/n07NXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C853E606A682
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 00:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C853E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sBZTaW51
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d07494b0so5022127b3.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 16:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862777; x=1797467577; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=sBZTaW51C/Fc2Qj2Er36jpHaYdS68epAN2XPvcp5eu9YR0oBreA5iaYMYedvnEZgUS
         Bt/m/j/+Mz/nfcSTJoSEbJr4xF7K/NYBb0Ru87JwITm4GiRz9A/4lDAmpVIlSXYuBCja
         YqRa1+cgeHeD0KXzRmf4Rju7Egtzc4HIP3MxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862777; x=1797467577;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ao+stzRqGpyzhzWbC27xJ3ajxZqrCdAtDLmxwrP+U4E=;
        b=gdKgEGyZH7XCD9Xn3LgZq6sB9F8up0fvgH/8H5mvUD4iDUUamLTAwb1IVxEzJ/v7kZ
         mgtduEWsZF8sVP7tDt7s0xdajVCCiFmh3Hbd55UsK7NGqtKLTJoWlqxohXz7KfpBficq
         Yx7KDItDDQocQl6uV2d9cBFzKsXu6vml3SRUHViutvBHQU5ISgKTf8w+FpKHuPMgFpyB
         sqT9KAEKV7yeecmFh4gvsAUz2kiApszKOk66BRDNV4LTZdgECky44xxwdD51J5bAQluS
         Rc+wFdds3z4sC2ULHN3L+HL0m5Urg4JKN7ttYSroW5G6e7+587nBi/5XZFQxrMIKH94D
         PGdw==
X-Forwarded-Encrypted: i=1; AL+hErGgnjr26Qf+ecm1WEalxuAKaggVZzwTAV96PKbATKRujg6rF4754XMC0e6GwEcHRo2/o3ntGl3xFQU2@vger.kernel.org
X-Gm-Message-State: APuU4Z9meY0OS+81TflNXfEMwe9lRN7qYGvEaiTK/DiJLP9RBbvRgUJ5
	AayX7R0ZhKgS6Uf5PKKJSGQp/A9e/uBM1WvntosCO08mP4qb+IhRjUy0npy86U/YxQM=
X-Gm-Gg: AZFdTZca+47+1Da4Vt552JvjtyWvAA3fNQZ8PCopc7F93CziR0VmuFb/p+bG/5dWMC8
	xT4txAjPHkvgodovaE+FL+q1ra7Vgy6RCFlLcQc6nwUCpToKUJ6re5MPkTmmgmAC+BA9vXmrJR8
	kj8X86C5YAORlLaL3XWuSW6ZeT8ziZR+Px5RuqsEfZbB0Yzt/PARXCN0Xn+jB9YkGLW9DA32pEp
	sqTZaZPt0y11i2545HOTsl/HT1O4fWGxvNlvmI5IZe7+5pCJBjRtwu/pzDfr4j7BHyrAtNeIJ0r
	AzSRuQqjTSE1P2h6dIHmfYZ31NI9Q/tdVWuxfcO9WzNcFEUHa90PsPwGzUZ/a40Si7B/9srt8KU
	68HWaL5ODsd35Jl73LYsVLiK1bbEuAN9WD4B+S8tj9ZBzyDtP05tGbBoDF6xheoTcdBx9Lo05Rx
	fPjyvL6yS5U2XGsQ2QVlHGgPie8Q1mS3cu4MM/U9dvGWvWVxKdJBH75tCPlTlMPJb6VwxKg+m3I
	HNCFDne/mBz5YNa0Qh5JNPXUFF7tA0nsG5yTSWIZA76leQ28lZqES/DVbByCKIEENmPYX2YjTf5
	27oMCaxVr0DqcndGr+oChZxSZguEtpbtcV/qrXTG67C04NtKir1HKHgoIA0MADSIxBCU43PhcLX
	WH/Ams7uipeTEL4zYNub/B/T2MdPyBGHSrbk+S9uaoJgTYNCw+l4u85S2gQEAgbcPwcqqzanFa2
	jzgXwq1c2cUyuEsJn9jNLH+ql8vszgE0kbO5NSpM5qqffUnvAQZC8zemuFthquR2zILWVMV1nOM
	gtKGOBzTRTYuNPpujk=
X-Received: by 2002:a05:690c:689:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b74866f24bmr6112767b3.11.1796862776725;
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736676f86sm17652797b3.19.2026.12.09.16.32.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:32:56 -0800 (PST)
Date: Wed, 09 Dec 2026 19:32:54 -0500
Message-ID: <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline can't be
 unmapped
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org,
    Jiri Olsa <olsajiri@gmail.com>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
trampoline it has just created. The next patch seals all special
mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
uprobe trampolines, and then this do_munmap() would fail with -EPERM
and warn a second time.

Nothing is really leaked if the trampoline stays mapped, since
get_uprobe_trampoline() reuses any existing trampoline which is in
reach of the probe. The failed optimisation has already warned as
well, so let's just drop the warning on do_munmap().

Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/kernel/uprobes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index fc07bcd0f462..f3e99ec2c635 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
 	if (WARN_ON_ONCE(ret) && new_mapping)
-		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
+		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
 	return ret;
 }
 
-- 
2.56.1

