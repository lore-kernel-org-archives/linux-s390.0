Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817877;
	b=yZUww1qWCdb0ImuZx15OhY11ABPEx1EXdlcR8GV87tGvBE3MdBx6dWLnXYRn2zBFzebp
	 cHUFoEfqEEmW5tfEtQ0lSwXbFOJVESMYJXitBkEJ36H38ukpuaQ5asftAkW63ebmnjRKW
	 Q8TmHlGXwMZv0/JfoaB3O5HJA9uxJ+30Z6C8UH2JefAYLzn9eQey+WlKdniZMn4F5VHb3
	 TKdaiCT3NaLFr6Xwiv9ibLQIWTD9hcPyShaUZm8zyBb7+IQ9qAMetVgbv59KJnVUT5LiG
	 hRGZ3QifkEVWmlv9mCNkbC11amfyZ2gqk6Le8Gt5hWBa8iKOqB5dA6IyyNp+581PbfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
	b=2pHj+W7LAXurrqWA/ySO3x1YvKk+iIiz6FS4EFpOS7eD6nS9g1TreTAnL40feBM9lU02
	 G6M+9YM6WDRT2wW8s19n3JcUFwfzwGwCRj2/3W1XifZ9CWOKDJ/bTrLsYW0QdSuij8TGG
	 MRCAuPBfMeOIn2HcL9bThfJp+K1pG9qrnU8FTNaJzmgN/vfXR8216TmmL7mNakiorSPaW
	 DqIHEuSum/X7v13J4MeAWzW2m0aRV6OJOlgWnY+F8py+DC5qh9a0NHG3KVokw98D14TSp
	 slG+4FBrUIUybn6REDPRs7Ep/KGzyYbhjoh2aqypL093p7RyJKOMMFmGu+jI7BEOfYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EAC606A684
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 12:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EAC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=YUkhf0fW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so5852435e9.3
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 04:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817876; cv=none;
        d=google.com; s=arc-20260327;
        b=HpyTwxV1rylW0urCPtuoIF2/4yhIFrjjliOBh5ISjufHCpgVojBgi38flMv7/EA9C9
         DxWA3Z0pU44UWh/hOXmP66CanhK/LhwmmuFJbN6ltJzlQ0TkxBpRnuoCLPrgfkqKfYI+
         xS9HsGT0ELWyGFumEzr5Wiqk1KFJ6YkL48hYJazExkAw7y4jxXxN5Q8EVI2Ask0z8EDT
         j5CJ6NowegjC4ATz/n6lTkLbrkDH0hQjaWvWDjFI84MnTlIJ1/pzvudJFr/cIGSIEr4N
         Imdw1wFLonKZ4SW7/55wENGbJmNiyCl83TKGA7s7LHjeH2dFseHV9/R6Wkb7sRgR/YqQ
         jVZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        fh=VgnZDI7J31MAds3nlZmvLdLfjPpKnp6LN6pehfNKQUs=;
        b=YusTOdrts9Ub+p0QR/7Xx5HzVBpUfYBVn5vJvKuDjdHc2aoEPHkWsZIRc/Ei2Zx22H
         K8iK5BGDi+YVFS5YDfj8xad7+JXsp9vTVGvZoYhjOrf0n4GLbnslnKcV9j1I0zLBBLBT
         0sWIk+0n2P0u9qrQEmzWINGHlhl8aIt+/NNhFpkywILl0i8jPjIFNtUMoODix4eZpavZ
         9bVciLv7Dz73TIgaL8Ebj32nBJvewK5tigrWLzNWFIQ7Bt8A8NOL4HvFkrWUowd6GftX
         zkbVcisaH2V88z2R3vA6BkM0wWYpKDJxYvcuDxqX1jCXzfo6JNPVG7H9HN95tbD3YL8U
         ozRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817876; x=1797422676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=YUkhf0fWAw2qmGgoQ0JjsWv6hDlYwKJ1PP5l+DV6SfpIQkIEUV6UjavuJRdb9Yqjc1
         32hhZ3TgoIzyZUVUrLLaKqy5NBzqI9kPDoBay2BA/hR7ylAhVnGJA7alLqUiNtZDQjH8
         nSa8uQhRkQOMBlJeHgeEKKXKzOrO2lIFCj1GEE3qZiIS5nREOA1RsdHaZKqQTT0F0v8P
         fLix6jPCqxl7Pjd3ss/2nn5z/Z3YQcMN6R6fehAZOVrXkiwJYjaBU3GlRX/Xr+tKpFoG
         4K1B2812YFvW+W9jyG4MP4UdH3WyABHbilgphzhOn5o/lAB1QixKFeIVLJUqWuT8hG1x
         UmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817876; x=1797422676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeOJjO/dsVOiRYuRKN5KP6NDkPGG0Gc5zjJmPpRCm5o=;
        b=vtiQPKZ10c/y+IYYsJ3Y0SrGfvlqioK9x1wR1XAGZCggPDLLlo3DaKpF26tqBUpA2m
         XuS4HG1N3zhBBufpU1oDlYunxrxgDHUdTA9tSdpd6AqtqDzzS1fj/LE3UgFHXeDJjmXL
         zFEON1zrrLxF+idFVP/YLx3rmUrmjdLsMI09cUwbQr32HGQj5mHehnVMS1F0kBE1cBXZ
         rexylf194AUjDW6KvBOsGzLPQ5+p8fYCv7Al4P9cAwJtbLaNYejvtsRJhHl5eXH6euh1
         c7cltQW/0+PZMC40p26w0XsKfqTopQAiTfCwhYEgL0S/iwCJ4dnevmFmVLdgqzJspRQ/
         N79A==
X-Forwarded-Encrypted: i=1; AL+hErEmbAog7p3HPGAWDjOoJZ6/UQ1cfRtp2ZmrdywA+lwX7s+82D08Z5udh4Y3fpxdg3ypGQbaVUJFKKIN@vger.kernel.org
X-Gm-Message-State: APuU4Z+OzHrBAjS/c55wwT5rP6mLdNy/hd3i7P3LOyqrguG38ope2FyW
	CwjMlRXQ/8WrSniFApJi+ziXE9PKGnnnwKUa8Becl+7yrIHFzYBO3OmbZCLMsqHhtriafqgIrKU
	n3S2U1n0eDJuZfWPjWxdGO7ZjHra4LEc8ul1Ct9Kyrg==
X-Gm-Gg: AZFdTZfkiklZ6t9NBQqPOi3FOgYgJ6398Zq3LXDpe1Nvw+Usm9L2HuGO0GbfJn88vTN
	v35rNOa5gBfNIPkImqVIn2Xk0wYpPoG+CYnPiTtmVljs7x3sQo/AiVt6bKxiQsMpM5MeulKT2nh
	FAnsn3kJWr2rAoTbEM6Jiob3MkjJH6nrkoZLVkHAhGA9ienVG1jtXhLqG+U7sJ9+nTu8xTbzNes
	A5ZG3IhtddsQa7E3q5vRRgNYCm7drU7uAl/m/5dX0Ru33BwTzbak3saOL3aKU5QwZqBydBBBC5V
	bWSYGhHmItKWcEYSkw2bwmreQBkAl0Dyxl3HRGZOhYOTRZ4w0TthGBgzJ70nCCPWUER3EoSYNif
	R1JWMLP83pdmATfiPza/pbCCC1KuzG2SQpOA4hgLNn/LmW6eQ3OjsoadED4bBnAem4CWWz6y7m1
	PMGIbccuLMbEOjJZdJBv2/EkGEYCG6hNVm8RwJ5XwVlnxbsmJRxRWkia9AhvYV1rEH9nSgFGm0G
	f5new==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bc0ec7006fmr50694105e9.0.1796817875531; Wed, 09 Dec 2026
 04:04:35 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-9-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:34:19 +0530
X-Gm-Features: Aa3M54oXnhjtAyU12SJv5Zwcfs7-pV9ZpHc0jt_xB9YaOLbCfg-rJyYQlo3fr6w
Message-ID: <CAAhSdy3gnV=k0Q62r7cN-r32pkyZHujt-wMXyXH5pHkCnsFh+A@mail.gmail.com>
Subject: Re: [PATCH v2 09/15] irqchip/riscv-aplic, hotplug: Update name &
 callbacks to match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
	Anup Patel <apatel@ventanamicro.com>, Conor Dooley <conor.dooley@microchip.com>, 
	Caleb James DeLisle <cjd@cjdns.fr>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Herve Codina <herve.codina@bootlin.com>, 
	Chris Packham <chris.packham@alliedtelesis.co.nz>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Sander Vanheule <sander@svanheule.net>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Christian Loehle <christian.loehle@arm.com>, Atish Patra <atishp@rivosinc.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Zqiang <qiang.zhang@windriver.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, Guo Ren <guoren@kernel.org>, Mao Han <han_mao@c-sky.com>, 
	Mete Durlu <meted@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
	linux-mips@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	coresight@lists.linaro.org, linux-leds@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, linux-perf-users@vger.kernel.org, 
	linux-csky@vger.kernel.org, linux-s390@vger.kernel.org, 
	Prasanna Kumar T S M <ptsm@linux.microsoft.com>, Saurabh Sengar <ssengar@linux.microsoft.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:02=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The APLIC direct-mode driver registers its CPU hotplug callbacks at
> CPUHP_AP_ONLINE_DYN, but labels the state "irqchip/riscv/aplic:starting".
> This is misleading because the 'starting' suffix denotes the earlier,
> interrupts-disabled STARTING section, and not the ONLINE section.
>
> Rename it to "irqchip/riscv/aplic:online", following the naming
> convention documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Reviewed-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  drivers/irqchip/irq-riscv-aplic-direct.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/irqchip/irq-riscv-aplic-direct.c b/drivers/irqchip/i=
rq-riscv-aplic-direct.c
> index bfd11a884316..2b58db452824 100644
> --- a/drivers/irqchip/irq-riscv-aplic-direct.c
> +++ b/drivers/irqchip/irq-riscv-aplic-direct.c
> @@ -181,7 +181,7 @@ void aplic_direct_restore_states(struct aplic_priv *p=
riv)
>                 aplic_idc_set_delivery(per_cpu_ptr(&aplic_idcs, cpu), tru=
e);
>  }
>
> -static int aplic_direct_dying_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_offline(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq)
>                 disable_percpu_irq(aplic_direct_parent_irq);
> @@ -189,7 +189,7 @@ static int aplic_direct_dying_cpu(unsigned int cpu)
>         return 0;
>  }
>
> -static int aplic_direct_starting_cpu(unsigned int cpu)
> +static int aplic_direct_cpu_online(unsigned int cpu)
>  {
>         if (aplic_direct_parent_irq) {
>                 enable_percpu_irq(aplic_direct_parent_irq,
> @@ -314,9 +314,9 @@ int aplic_direct_setup(struct device *dev, void __iom=
em *regs)
>                          * interrupt on all CPUs
>                          */
>                         cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> -                                         "irqchip/riscv/aplic:starting",
> -                                         aplic_direct_starting_cpu,
> -                                         aplic_direct_dying_cpu);
> +                                         "irqchip/riscv/aplic:online",
> +                                         aplic_direct_cpu_online,
> +                                         aplic_direct_cpu_offline);
>                 }
>         }
>
>
> --
> 2.43.0
>
