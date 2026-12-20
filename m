Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782783;
	b=34WSUNxQ2IM89gQznttEGRN5bfAbnPoSGPjK95IlqnK22cymylLNLx59ZMDphQh56hWT
	 kEWUbGG+SrevgcvWmWbinKwhkK1yZsgX22jbjzsIYna0HpTbAvhlFEQY2Zx9y75+tta0R
	 YnoBzgJXW9w++FOdGmMhVwn6P7YJr+Ub4d3oEZJfJZXcOR5jHm71+mO7emOOWO69QjGr2
	 1iRdF70yee0y0eA/3SR0xPM5+OsRpxDQKpHJGj409SSrJr65uCupOqwYhy0Hhjbcff/pZ
	 sv0trsGiodokp5UC/J8rIXKaZaShrGuKdG08ShK2TTh/Qslu2g7AqDIie8p/UD11XyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
	b=3/YarzJmUcDl3POrBSK3sILNwCqiEY8Nm92xzYhCoYmTC+29z6wSmm8FabiTy0X2LVL5
	 p2f7w+RAamMgI9RK+f8t+1Gz4/sEWWjKGItp16pTjsbnm5m2POjP1YakfGWxfSMHeBrt+
	 YSyHTtW6mT8k0jULIr1h+UQa3udG8lOKf8wEL8AWPOHk1Zi0pyyWvh46x3K66r6wKpRC5
	 QIMUNRPGdS0t0uUcclTQiWBHkzy7sq4VTRMdnvFCK+LwfNR4jGCPeb3Ms1PP0QKUkLEIT
	 xcnAaGYxDqqKTSytKrLAT36fNUWLvzsbO3/urlmiEMhAJexk9BHV54ZrFkGnWxFDE6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54166606A332
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 16:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54166606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uU6DiCrp
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so23946835e9.0
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 08:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782782; x=1798387582; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=uU6DiCrp1cG6nHzsSRtXEJDlMEgJClTPoQ/QeVLQORqLkllaMDUD0j4YU/cN9lB62y
         U0dhCdzFz0a6xGkngD/48gTzt01c4tPK6aEzycW8dXXooGx9bP/iMaw+fe5sYf88KK1f
         lMl7w90T86E44rlTvbLQAi299VIXKW0sJE5X8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782782; x=1798387582;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUyee8igo/0T6j1wU43O3K1IptZKt5k2U9c4h6FRezQ=;
        b=eHs8T6Chf0pkbJoQOjk/uBWKFc0SdSBglA4QtkYtLXrTM8+4kwLEkuxfYv2z64OIFd
         JYaenoGHJWxc6beSizwfoSpm8YQuYCcIEKxW6JHFRqMOGdqnO4YQkrcUk6PajPyOf3fP
         TYLxf7wKQrBjuw4eVluh97xqzXPdWEYRjzK/mLEp1de04LaHJe9DWljDzOkwyNafWKum
         KiK5mi8iv4/UF36W4MIgMT8U2u2yqpxDJDcaNTaFBz05JwaxKZKef+2K57073Cb5fFJk
         jLWJShp8K0AiN32WcUtb0DGX8YOotY5VWA161AD0b4TCvcUd4CCLXIWIZnmP5pkPfXG2
         kmOg==
X-Forwarded-Encrypted: i=1; AL+hErHIwEidNPYynZUScI3Umj88gROsYgaXu+Za/s2Y6l5+DY9OIfNkKH1kzntrZMuH5X7HSfG1Zz7fCv5d@vger.kernel.org
X-Gm-Message-State: AB4q+uEMMO4jiXLaZNpuyrCpn4FlzkzF4+rEcP5RPngdOLqrcTttwj07
	EzwuDRFty79rUfikbhGd8SjHa7iGKlMklracUrZkvxf57gU/gpJ2TwxQ/1fMPxA1YRM=
X-Gm-Gg: AZFdTZeh3JNbeLT+DU1Wi1efqth+cdFV85ZwFNcQBBOykzq/7JcIsX5XgPhZSoZ/w/Z
	2942gw9SQpyuf6HxVonzZn0jdLW/OGS4XQ7qSSAhAR1Uyyci3ufA59WQckZ20Jrnmqz8p/dRwnl
	d25hg4+aHzvbHZlp+sOz4kKO18uyUwi6zffIpDNV9S5kLcuo9tJ009BNyt9qUsDzSiRh+vnNb2l
	EBSRwidA78tgH3IDS1i98WenNhrUId5QgiagrJgGYzGFsIZpZm4won43jajiEw/QamFRTuLTAeX
	tdfE82LRyjJsgrdm50n9p/ddDi7EcDXbW/8IASX7dNMoJzJSatJCPS4+h77hVvtplOIG0xsfgHg
	Dt1NVdEq6BZ3qJklAzaks36O9sRYdZCsYlF38c4kawVGi3MmC8SrV2xA6/i6HC1ux2mn2lc/bPM
	qnDCnbmzLPaDfNLHm5kIXt6KEPqCCTQp0hRvCrxBNmV2nC9dTbIwTs6gD5hSz9vHIMqnsrn//SH
	POj1BxCglg7ZSBE/AK0oZ6b43gpxH6cW3E9GvUnu6MM96d/AXjfoZE2yDoEo8i2Dl6Quy7X8Yxv
	oH1ap0bfLomObmyaraJp8FTB04dntEG6aiipEIRzm4pq/DBpNgJ4ct88kpIKLPTttp+oB/mMGDT
	hc9sL5rcaqRu6cE/M0V23lvtxTv3n+Rccm4KiXtVLruKtv5KzzwvDCC7zmll5NCZS3hnJdhPKdu
	892E0UJfkscexQKviWQirH2wDRRcIpRfuJMNHeGMkSDQYlxdNLHD7xyOLzcCkKRdwJ1Ai7lm3TJ
	QVgwhCtM0JNKPQjYLOrKsoQCgpEDKs/WrfFEoYP58w=
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdb25557eemr75968545e9.26.1797782781344;
        Sun, 20 Dec 2026 08:06:21 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12583395f8f.15.2026.12.20.08.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:20 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:17 -0800
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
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
	sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf8-VP1Y2Upjag5@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
 <ax-5e60hEViZVZSn@krava>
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
In-Reply-To: <ax-5e60hEViZVZSn@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Jiri Olsa writes:
>ok, I think it's better to keep unmapping the trampoline when the
>optimization fails.. is there a way we could seal the mapping only
>after the optimization succeeds? from that point on it needs to
>stay mapped anyway

Agreed on keeping the unmap. v5 will leave the trampoline unsealed, as it
is today, so this patch can just go away.

From a quick hacked up version on top of that, sealing it once
swbp_optimize() has succeeded works, since we still hold mmap_lock for
writes there.

It needs a small helper in mm to seal a special mapping which is already
installed, and trampolines aren't sealed today, so I'd rather look at that
separately afterwards than add it to this series.
