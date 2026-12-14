Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241218;
	b=SPZtG6MAwuH6qvBfKf/PA9OZwpv2mAEWXJKwtyXPSVbAp1I7mrtUpJBwrGvshViBGeEW
	 3MBSDt4cu9UbhxkOXcepOO8U98VaDZ9uXY1jqw5LsCVj5Ydv6qLoVGAZMgKYgaewVn0SD
	 kTU2gSpfd04CDBvrK4qmACssvNG/63613EVvvBjJqrljQQS0vQ8zTW6W4NfbeH2DrXt1z
	 Y31eHrQGJHfw67oHWcAUiocl02i+UuBxXjIqGGbuZ2C6yKHHvoknYun8j5F2fXZocJNBK
	 +bpeJHHdb2UcG1SFVwctqtsXT5dvCRz25uIUxK3wSm0QWi1221x88DLMxDQFUI3s+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
	b=Ygm93lK/FUADtwDZ3gMpQo4SsqEF8Mmsmvh0HhaUf8+W04VcOqVsZvcHddtP1vkbH5g6
	 oIcKeuAr+U9wzsAgoCjr9jkTkwISwXi83fPGYvo3p4so7Wt7sKliirODuuWTZs1cxzT91
	 zURVNjWrKu1jf3kBshxu5zDPNOkSy79QK0c1yiC4YRVyk5RNL5Lpbrt0Gd69oNaZOR7Ff
	 lluc/g5X/1Th408KlvmHVegyLR8JlXiHNf/8ySDDVWJPb0RmiP3QMgj0NnWOlVIn3w5LH
	 b5+gcX7co2o9w/7pWayQcT96B3jOLd7zYR+ZmsVVKVWNcI25ivXbrBueInYQHRnfh5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bro/h44Q";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542F8606A31D
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 09:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bro/h44Q
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so1863410f8f.0
        for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 01:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241216; x=1797846016; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=bro/h44Q7nOn81u+8e2cYFNHK3pBxq/9PKM7O/HDjLXIGzkj0G+ufO8ZUlK4MVD/nl
         Z2tbTJ7vc9DprN+mmZxzYhxwqX7YOg52q9Avu9pK3m4SaeuoujOZTlU+MIvIlqrDsbsx
         mCCe1sequKkM9KAILzAprsSr+K5EK941BVEeU1K8f9Ma152G0glDvzRGQvBqBVV6OKHK
         M+gcBCk5YRReu75mSAxWZTXiFRl5RaCRfgVDgkEpzBiYf5MwSBowFxJwE6q5PMPA67oy
         ZIR6e96h3+MEIjSCP4c9pMfz0meyNDtN+RwnDgtk6R2gtWXWkyL1YRlGL/RhRX4SUTrb
         H0Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241216; x=1797846016;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3vLBYcY7ojIJYjWsY1IZuPmHkzjQHXyv3vShLSTsO5s=;
        b=sJmnF6UtHVwe1QYuNYhqrHl0KMyh89pn0qrAfvMW4EIXAUNBpKuleXOxOh837+xY2b
         BXYoJfb9XR/04VN8wI3IyEBf9845W+4uEdMz1hp35niaeJBS5an7XsjMUTOqdfia+JMX
         tcoeEelD04L0pPLFGmC61TZEiXFI1oegND78RQvEipl6IPICeKA1iUNtAtpKw4YkwncN
         tSle11QjmNXSbiA3Wqz7Q9pegcfvGS9BTf2E6VnZ8xoJtTZ7dH5n1LOpr0s+M+aB1XAO
         jhqpKQa2UHZAaYyJ4oFivh0Rrxyr4JpWfPOYQhomq81RmlXppBnUXAvpSweYTXYdxfrh
         cnZw==
X-Forwarded-Encrypted: i=1; AL+hErHOsNkj8QPG9j4dIxzXna0R6AwGblbym+MmugDKS2qKLDD15UFmkynbq4wvkItHgTl6yyEDVCZoJQ79@vger.kernel.org
X-Gm-Message-State: AB4q+uFLyovawwH2USSlCrRnKjAZvSJ1cHG1yrUaOVV+EHcnlY5fz55k
	ONG/z9oSWiDl74qx3CuCuabl+6AhvFD8P7enPoRpGG0iiHb+UcE3loLb
X-Gm-Gg: AZFdTZd6mByKvKWcXU1yJ7VrLYsMUyyEJR9pLUQZibHWwu5R7AlfxFJWKb2iK0oRUfB
	PlBFFhInszsPiLB8mIx2iwcH2Vtb5EBmp3GcXVobEtVrn2HBXE7ccXa8ODkH/dcfbUIcHf3Mv4u
	UPNyMYyRg6cp2AnDUfqrM550M9sadRALPmMGeUezi2UflJoynuACU8qtvu4fYRMT7A56cfaUJVF
	lDkcHQpdRQwb4i+rPYcULNYQ1EopH8nSy8JbxMrOECTUCsV2JDZl69iqadEmo5eV24YLrTSx+EC
	p53EKOGlARJmLFdLEeACGbLSMMv3lZ1KTKNEEaxycmzbQaphAPnFH2UgoYXqGoMnxCfHATXCouS
	+ORXbnivhwaj6khtaii91nDfpq+YneNliSgZ7ww1jGE7nU6wYSSaesSDVdpO5jqCJWNasDD/97b
	5ALE+B+cSUA3jYIdZLXhxe/2GS8SY7lSGeuYMcvjFU4zMUU+XAiJ2e/2e1pyRlYTnimlfqs1z/s
	YoS2xUvNOfTMZDEZ4lQrySz6ah0kcetQ22POk5LrxF/1tfALrys5O/Lmoba56JPT8hvNZPA27D+
	JA==
X-Received: by 2002:a5d:5c81:0:b0:492:20e0:f200 with SMTP id ffacd0b85a97d-4e4e472a57fmr9512794f8f.14.1797241215436;
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm9237747f8f.51.2026.12.14.01.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:40:15 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Mon, 14 Dec 2026 10:40:11 +0100
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ax-5e60hEViZVZSn@krava>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>

On Thu, Dec 10, 2026 at 06:39:47PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 09, 2026 at 07:32:54PM -0500, Chris Down wrote:
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> >
> > Nothing is really leaked if the trampoline stays mapped, since
> 
> Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
> ("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
> whose whole raison d'etre was to eliminate a leak.
> 
> And this seems contradictory to the documented requirement of mseal sysmap (even
> though it's already incorrect in practice) that you're not allowed to remap or
> unmap special mappings over their lifetime, but here you now are in fact doing
> that and just hiding the error?
> 
> That seems broken?
> 
> > get_uprobe_trampoline() reuses any existing trampoline which is in
> > reach of the probe. The failed optimisation has already warned as
> > well, so let's just drop the warning on do_munmap().
> 
> But the warning is now a direct product of this not being sealed?
> 
> This feels like a lazy fix - honestly I think the series must actually establish
> the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
> to unmap if you really want something sealed, or if it's sensible to unmap, then
> don't seal.

ok, I think it's better to keep unmapping the trampoline when the
optimization fails.. is there a way we could seal the mapping only
after the optimization succeeds? from that point on it needs to
stay mapped anyway

jirka


> 
> >
> > Reviewed-by: Jeff Xu <jeffxu@google.com>
> > Signed-off-by: Chris Down <chris@chrisdown.name>
> > ---
> >  arch/x86/kernel/uprobes.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
> > index fc07bcd0f462..f3e99ec2c635 100644
> > --- a/arch/x86/kernel/uprobes.c
> > +++ b/arch/x86/kernel/uprobes.c
> > @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
> >  		return PTR_ERR(tramp);
> >  	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> >  	if (WARN_ON_ONCE(ret) && new_mapping)
> > -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> > +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> >  	return ret;
> >  }
> >
> > --
> > 2.56.1
> >
> 
> --
> Cheers, Lorenzo
