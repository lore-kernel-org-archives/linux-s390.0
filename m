Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854808;
	b=23Sn6Yfh02lGv0vFJaYtsQM8Nrxead+5rWf+FxRJmimfGiLa96W3OAHkr/ywbaHstHUf
	 oiTvISEU0PK87TOZs1W/k3grbC4lB0RaivEXYW4prbeSz9xPyrOKU15Er7zMU7Amw3inj
	 VCYJ7eMF4/y6bOPMniu5DKwHoIMTB4qeXtWRXkRjtvDoXwyy/lJQtggoKo4gCaLOfLkWm
	 2XUvdVc9fgvLc9mt6i8ehKFGc2iqGYl+uw34+RNmiZTg4wZIH0z70JIDaHjs9w9eoGW+R
	 vNGH8NY/4SPJn9JfrjfAtbdXRiAmmxjgS3Lk4FIsjQ0+vtNqcagqJxnq+xBCO0BA6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
	b=zCmWSQAZ2kdEIdjmca5Y4WFKfctZ5NN+XwwtKjBMH+6PlKEzQNnW4zVJE0Nz6O2DuWbn
	 i45+CnQUqThEc87THofVXwtxTjAav1kanWYVX0TulVFC+kEHhPdjskMBq0vAzY0haLYtE
	 ICg07RvdNjKq+c+5Der76vahAs3E65TE9O8xYsMFa4UqPIVTM7ldA6gZ7hleK9SrBgC+7
	 bqom6vC5GJbOnBI5GITWnNN2cW5u/S7HP2lXpjC9wyv1SsjPAQpTByqOI1JpjfHw+nrI5
	 UP9cbC+5zqWz5YlxeFlfIIy7f/hv75+APy3MnLCx2oo6rttG2Im0AaslPvmOSbbRZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01722606A31A
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01722606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6H214zN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so2830f8f.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854806; x=1797459606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=x6H214zNKet77Zny0ptVMf1yRf/2rJ1TYO9dsc6eiUWbGltW0p3XWJkuTA3LmtMPXf
         FDz20R8PBJ+ay/E5CnwvzXLo9DtRBIe1SZI/z5Te7jh1OHbuCqnMGKNjtRt13qAHeRyo
         wpIA7eayUFQdqXxoeTg5uQv4MHcMdCGFKEnMpX0SscT0HDvUoAmnNtPv2RGofLfhtxgv
         +MaLttq4ysreX6HUr1AI2QXO/mMh5O3mh9VjyahN9+aoAntYZiH8WIvq5GiXel2laNV0
         D3ixXgBs/1wGq+KA9dINncH4fS/vUx0leb8/Oa/+Hc5fTAWqOwzP22Fmu7s5kf8zknnz
         HbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854806; x=1797459606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAmlijqIzLeBBhGuHUP0vuRlBAns1u8GQVgFisGzP/I=;
        b=dHPvbq66HY/k//kXOcjHrs/1aBqND8lyVlXCQyJkqFUklvzFy/LzAZA8gqAnRfyNRI
         3j9yWAvQyqqE0SoNz2gHT1eFnJhhZnGHr/YHGKAPpy9klhzPcfBypuAqFJXubEYawNFG
         pwzwnCA+ol8Tl9GrhxjCfzBqiAPL4aQZ4cK/x9NKXhPzv6pFLU0TnbGQ+P9yf4qvY8oV
         J8uw7TU8rBXX3WIR5pLXMMK5X9G57H2Zbq4jzwbuk2V8rDxOE+A3hLeQbdB4nkzVqSl4
         bnB9HXno+C5zroJdUb50wszTV4TwhdTdIPa/Hp5hthpsZPj24P+1wb9VCoiombUHiK0+
         um9w==
X-Forwarded-Encrypted: i=1; AL+hErH7n/d/y8/5b2D6zeKnMUgFG7gEIT76VIDgsNltRPtuAXXXGDOKBLgOPcKWyyoZKSUiUYd0sF+1ArZI@vger.kernel.org
X-Gm-Message-State: AB4q+uGTWDkQ7SA14QpWtA08bEc2Dw5EFPlAcWQ3K8d/ehB2R5xpNNin
	EfkVuRz+B2/lH379Ijkuedb7DDhJH6H1apE0SLUCBM0n7w8V/eV4x8MG
X-Gm-Gg: AZFdTZdygsC7KONl0Wd9qiJNwUQ71Krn0M4THVD+O9xwJAGZt//eVvGlomI+1DKZVfB
	5FnkS+On1usYAM6HSEhhLw/qfGOwN9shfBNH9Ulewn40HtYQbLS4jWm9LZMhqA7zG7Y1TP0/HaQ
	kZRpttMFzDiw1dBjuKD2/aX05dtJ5ScQQLagaWAljUrgwMUTHPAQ0C1H3fdxcxhNBp0V+t8R26+
	fJvETjZFkIT88jlh9JxhGCgrLndf0qCDk/CsNeZStJNKDYMzdJ7R+O7RdRaxOEvkTwIQVxASxSj
	GToAvVw2lXNVSmejUGWseENnvfu3RmeIwed6a2UgNe9xc8uawH2Hi6jjSahSDtzMiAKznxuVKmf
	5Xh/RFfNNqq925cbqsVpk1yeuAmjTxKvo3nU2mLUhkGxP+aMz32X8mIqi1BAnKXOHhHZGi7KjYI
	9OAh1TQSwLqPDwKledu9dD2PS+LqBw6OACP5Ky+LETJvJntoI8d77M2ovUxdsGaLYjEBA4ukWwP
	jT6U9GVe3imebRki+0A/R9Ivwi13ZTvht1zphHZHp4VG3YvVANwlQ62KZzZ7UpGyyelJnDDEaVa
	J7WofH+NtF9bKUU=
X-Received: by 2002:a5d:5d0f:0:b0:4d3:82e4:74b9 with SMTP id ffacd0b85a97d-4e04940be3dmr7144730f8f.39.1796854806134;
        Wed, 09 Dec 2026 14:20:06 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm9583218f8f.46.2026.12.09.14.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:20:05 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Wed, 9 Dec 2026 23:20:02 +0100
To: Oleg Nesterov <oleg@redhat.com>
Cc: Chris Down <chris@chrisdown.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>,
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
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
Message-ID: <axnUEjw0j4mLts1a@krava>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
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
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>

On Tue, Dec 08, 2026 at 02:25:26PM +0100, Oleg Nesterov wrote:
> On 12/07, Chris Down wrote:
> >
> > If swbp_optimize() fails, __arch_uprobe_optimize() unmaps the
> > trampoline it has just created. The next patch seals all special
> > mappings when CONFIG_MSEAL_SYSTEM_MAPPINGS is enabled, which includes
> > uprobe trampolines, and then this do_munmap() would fail with -EPERM
> > and warn a second time.
> 
> Well, lets remove the 2nd WARN_ON() then? Rather than add a
> not-immediately-clear VMA_SEALED_BIT check.

+1 the 2nd warn seems useless anyway

thanks,
jirka

> 
> Oleg.
> 
> --- x/arch/x86/kernel/uprobes.c
> +++ x/arch/x86/kernel/uprobes.c
> @@ -1184,7 +1184,7 @@ static int __arch_uprobe_optimize(struct
> 		return PTR_ERR(tramp);
> 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
> 	if (WARN_ON_ONCE(ret) && new_mapping)
> -		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
> +		do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL);
> 	return ret;
>  }
> 
> 
