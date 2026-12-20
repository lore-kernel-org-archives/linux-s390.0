Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=gPgXZVWSuFfq5IhtAM0eF538Qb0uUdvPMYJhjziH45xJrIEQGwlLG4gZYVG0gh7N66Cf
	 swvDgUlFjL6wRYKOUNgIor06A/atEWV+aNyuZcc439wznEvZtOUeiQPqzk/mmTpQPaU9y
	 xm4im+suWUMQiYUC5++OAFe/fCpGmk6wL4or04wkUl2D0f+JWUlXC1UuwjzKPxU43WdKn
	 OWT14S1PIBc4ZgAH6v1DHlFXcsWdy5Jde++DH4wC/suclsThYx73JNEWeQeFgj61L5poW
	 SKJPTlZH4GFYjuy0SjJ9oAamaBHpSbRKTWUTdkfmqYiC55w/coXtdtPmRQCEghin4eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=e7uZPITcbXi4AQMoYa0WWLNXm6P+y8rZhb2wQPSqFFYebjLxsb1GcG8GqMMlQGRdJOSk
	 bU9ErUhsVuaUjEHoPVqNUSEqQk30ol2ZY/PI9SiFRl18bZdFeQJSB5yZJYSWUphvlOzwk
	 FYgJ26Xw2h4zbHyw1UsMozEf7GSGR7BtHXsk+8iI5EMptbDxGfPimiO8Iavdy4a8kpDlV
	 C9Nv/iU5OCh5PN+iqSU58IEpaJePdk8leZy1rjuDuIvwgocMNZgJGuNRjuYuqHpiYRYaF
	 srRttYOjtzsBo1T+MuFowBE5eY3Mj1R1nkWv+6PJRGpEiD4Q3BM77K+mWV4acZNY8dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C052606A681
	for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C052606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efce28383aso156512f8f.1
        for <linux-s390@vger.kernel.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=w0lChU5ny5M8Uh16sXqSJnw1P+lYPNtuszNTKiBVhSPprHS3vlJLfEOoCEmPZNfuTA
         tw9Ko7/CaAP7QxRVRbsTidgvp55k7zgxpo5vcgONw63CD71fA2ryLOCzNUd2fwIYtmKD
         Rf/YoGXzMprU9yGHLRd5xeIIkcYqZA/Mfg96I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=h3HwnyKTcqVP8GofLCE1XgaU7Hcmhb7wMUQGneLH6+Vjb+tQm5kxZioKJQYxv30/GX
         BMmHe42pT2OtpnXVM7wKdQw0Iyg6VuKfPbb25atCqObtZfVRY7loYvEK3JurmL2FmTTh
         E1/UWaZm5EvMvCbvTIEFxnZrgxC249kDy3qkOoL1aKrwzmt9iKE30DMpBLP/8kuO96E3
         HxCZVOS/Ocz2Sx5JroBWKHLs5uQVsjcp4br/XAWfC5BRS6c2A9clI01ouBnxgBiCeFod
         ViIQczYvHlwOQ0TYJ9rYCFXMFdf0ryjPVkLm8qMIo6reTkbvw/TARYmour1ZVHpomO8f
         psoA==
X-Forwarded-Encrypted: i=1; AL+hErEUXtkiS0NfKR0DCaJ3EI8+MfJ2R4afxGSXALczM6lyFyl80KvNYA7Eebhk5GKLvUPt+UxAhVtMo5Fn@vger.kernel.org
X-Gm-Message-State: AB4q+uGa3HSZ5mO3RouvUj0/OL6Vintf6yVIXS+Zr5x/oWtym1Aoqs7m
	as4FC5+z9hj8x1fKniXtCxGaEEA1YxzRmt33iuG5k+tE3mrhJeNDy4X9obE+ABKt4zw=
X-Gm-Gg: AZFdTZey1JzEtkJjmW4O2GlAGWSHAF7z6Mkx84gttlLya6t141wRGtO2ISro4JvivgA
	uLJ1kod+CziZQEQZhBebai250Pw+Qj+ONC1dWr9hd9H2nmS9CcpYqHCiyU41dONI7bJ9EomDP9B
	dM/XX4MQv7YyDB4O/Ror3ip5dZ8vkMA1sLxA3LmdkdbwEn+k6MQ6Wkrwuus5EZamAmXbXFpmZjR
	VCR6euHycZEyxnj/a0+zKZt1y+zvYmJvYZr/u1V1Zvn7HmM2goAavJcx75YvGfcceL7SWvZWv4A
	SDMbHGjm7hJc4K0OMJJCsinSy5syPETl+9UOjH2szzY+PDSyrOh4+EBqUVtvRyqoaHrSem9tfLZ
	FTJDt80SbX2UZRsg56a+zCHqjmbqPIKt5349CIQ7THE0FYaBxrgvfxNCf9BMnZcVn47glYAAL2y
	N54X8cX3It5oaOy+zlkGmfGXZtgbPEwagODE27YwLCKPwudtczWMBCpyKZ3W9KLEtMc/QTGf/4A
	RgJ4LKROwZ6JHXRCJTuzYkKdbR6RIOjFxomYkMwP/JxeJO+EMSnrhv5Aw35RdFYUsFzV8mABu0Q
	jDKAqPrVfM3Y/aH997RsuP5NW9ec5Z02Jt0gOsUdQmrpeerP/PGY22xpOwGUbPV/e9+bOYwbDaT
	sRbwCS4AencMAsg+E3B+KsdhqiFT0hgTseBqp0tYcGmgrfcV6p8HS1N6dl5s0VOeotsBOekpDqB
	pQFS1KIhB4bbeS55IFmw6Vi0s648Ze9pPflDMZZuBFNwQqF02JpwC4qcSZWVP+vIjvcMP/JmXvt
	MgWQgrQ9rsS/i2V8vuFfYlaIwDu1iuFOqhUdcfgTeQCDmF8hp3w77xNopFitI1Z
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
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
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
