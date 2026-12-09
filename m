Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817822;
	b=AEgR9dOBjhvO1UhqlUFn2MY06eyQLKVqaszc2Uaaq+/zcy9OFoPBLgydm9heBkFjNSxH
	 mHwr4MoQg94dQ2rMO5QCvU1LEMfCNizgnixU9+RKd8ftlTjIWvhLjeLEq8XDQNsWiGmHW
	 T9fC3bbbT9vhJKQr0XGlXSBN7ySSPO9JQwkhbX//UqHSzGZQ4Rp2JwlLNZ2zFUiqKPQmK
	 GA7XvETtVZCkuQFJsbehniG/4qunH+jUiS+xGe4iwmjqocciKhy8gCyF3KecYOPVX3lC3
	 gNr9V5epfeFBC69UrOs7u1zpKfQRe3IB/0eCcEm7W+SN1Cbm/t6/5KPx0gEvfmK5uAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
	b=GIn7gOsv1eoz1L3qfpNGvQyZV4ArtPhEKb4ZDJl+gtbjzlHTOdqwkFGkpBNuBsbh9TUA
	 vJZ49FrAqUp/C0zPs/CtD7Ulxrdy+wMR0vXCoDRwfonveEZR6Q7MHnCdlaXZ5v3d0fRmj
	 4ehO1zgy/QOe5nA+36SVXmY3xUy70EpzLsZR6OSJHFUDgNVZDZZt4lt1rbt5uyuzzkG3h
	 s3cVf6i9kI2BNDT3DUWUC/J9kMCXH10e3z6aUXY55WAuIqdxGrAgdxLnKFAoMnDEjJ2ud
	 7vFiSCV0ukmKcPXZM4DMiaWvP0DhC5G8SuhctA7+i0+JAom0GJEq6Hq0JESfRHaMOYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EADD606A68F
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 12:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EADD606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ni7+qP6C
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so621865f8f.0
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 04:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817819; cv=none;
        d=google.com; s=arc-20260327;
        b=pZXWFJuIsoWWHyDxPSH+uCfOFEgUP/Fp2OQQK+v2TQVh6rbllZoBKrNSxm/rwgIkxG
         k/9iy1cVAQV4BquW7uBL4c+NT77iUl7TQZnxD4zzbcTwjZmuAbdc0DMwChO2wuwERoXh
         1qWxSRUvorEc0kDBYoPNyCtzPwnRhtJa35FvqTb/plyyUyGHvyDXwcuuhSN8ZM0yCq4v
         /5keP0H9/EUiqQ/WU8Qfd7zTtDqjQ8AwJvhhDgN0sfso2AN3PnQYeVV+Ngg8VObx+ZYX
         USamVEYFiw+286aV+fnVaRqMoAFdnvMjDCi7McdiRtOEu1WUrzIAjQkdvdAF4Ut7aXgM
         aPlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        fh=zK3LvrADHfX5cOOWH1wErUDt8hG2X0RT5zRlalXbqKw=;
        b=hyU75YTy2AlrGd7XrtoH5N9njJY6fLPmptNhyGpeRXac/cQqCuzXO8oDtUtjUIYr8u
         6p35AIlWkJFQ8JjL+VdZCGafBm9XWivrrWyXMdaKboFtm8G7zoKT8DR391VqAJ55v3Jc
         60Q/hUegMNsCmJByeChelhgXzwq+le9/tHwJtAR53Z6xGw6HS6RnA2oMpn8qGNjFi2S1
         KJzLPi0gJCUwJrPglZRP9oqkix/1ExEU2Eg1JC+QWjAj9/d1Cx+6yU2tXX0E3w31ttn+
         lIN7KHGCI0nBFRSWYqMki9cbdc3I5cAqkFLfhqVUT9+0aufkpLD46A+ztMrsPgGyIZn2
         tryA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817819; x=1797422619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=Ni7+qP6CiTRHisShr47wp2LmlifcUMpSy4pN6eS/xzccQqKJLFTPkGYXSou/6DeQ/c
         kavu1YFq89geg0tOmuREmLUaFtXz4AWt1a2nwZBhYrG72Ce1myEsfhNtCN68zSu4UZoC
         O6MNmCvLAMSMcJQR2GgAf+0BCxSCxFHGjl0hEqSSciFxy7g/oWzwts4LBt2raQCyno+u
         g03Qhb/lfaKz4Nchr/zlxxpxwuQTklM10l6VMw3s/oKSBblNiMR+xFy91f0TmxpWgQxy
         dgrz4pCNEN9N+EdoYVIOr4eI4Wda71BMjeJWBebGh+Z35zmwdkxq4SFyy7683l4bBqVR
         gLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rlTsC6J2T+sHciEAN4SWv3nlIbqvnIDsTZAZXR0zSDQ=;
        b=0QjgbMTinWKY/GrZqQjLx4fbEcEJZeCRmAC5H/TE0bbA7csUvSpXyjRDl7kTeb+rt+
         ZIsWp2/PqvUtm797PpDm80pPDegvKhVJNAiTbo4gs4ryLfWMnLW8xEPq/QufhKYWUBJ2
         6nNBDvkODny+TzX3v2R59vd3x9DP/y/nB6qBbX77DUfNy4QqYFd+gOuHPsVenOBXByog
         dhpblxR1OqclfLLHB3Y/cEJIPFnFrIvn18lGVXNIHhFsojAlrYs8AH5++Si7zNDzYKoj
         KFvlM8r57HhTyF7mfWOpvW2mvYNK0OETfsf7WEUVyE6PaKYuciGTSsqSd13KdUvRfVhE
         DYIQ==
X-Forwarded-Encrypted: i=1; AL+hErGV9M7YVYwg51KDZsCdW0C8fN2a4cY+jiRDKWN0+7mLI7E/Zj6m5L52JoFQN9mx0rZhuFUAKc+Q24C/@vger.kernel.org
X-Gm-Message-State: AB4q+uFgWYbUy4rsZf2ecg01FP8Pg2seW/0zgPJslHDRgbrolP5g55dB
	j7+d0XnTh74ut0H6dJdONz+9pLLnAkXp10YV/r6T6P4iHsWQ3se/w+W+CdBLX0LVsbITFCUVTBk
	NM0VbYF7c/svtXn0gHfSSyMYoAz5F7pYmSq4L12m75A==
X-Gm-Gg: AZFdTZdk7Sh9CaMhDT0pe2HO6KcfBxS2P83p8aSHlJ+9E0Lb0aQFEMRj3p3DrK4v9xv
	0eOx6OdFVs/25SmYwZOu53XDfeVkVCUUS3XT/p6jB1sZ6+qFCuBEnHq1gRGn1aA9iVKMeXsT/MT
	W6fTHDwJuCFN9RZy+BBEF7MepL9gm9zARHtCfpn9PIa7YO78Q7nzAbJ933DtEsuPzCdoKS7HPve
	6jZs+j2ibEBrgI5h6ZsudiGne0De+U/sl3Zu2/yq2wLvyu9H3fzzSo3fUmY0CHULZFNHids88D9
	dMlA2kT/1TweekyoPqRsE6wNYTHRWgN0XW+5YGUQF8w8ms+goWFjP35q9x0kb0Bhmm1fT4o219Q
	3rGUQiRMACHMeNOrs6Zp8mhwiB1fZi1K3Ub81KCP9rjUiW/gWbtdG7G7f2uR50QtfOytQDtiq3H
	O+s6TWQ7/NYtf/gRtkDiBQmwjnL/kaGj2spJAcLt4HY5IPYaLO5mtIBvRu
X-Received: by 2002:a05:6000:112:b0:4bc:38c7:aad6 with SMTP id
 ffacd0b85a97d-4e04a07f9d1mr3543544f8f.36.1796817819147; Wed, 09 Dec 2026
 04:03:39 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-6-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:23 +0530
X-Gm-Features: Aa3M54pYACqgr4Q0aqZbWTnTvLCmz2_0oVW4lYPqd6qtv7J5Vp-Hun36hjJZTXk
Message-ID: <CAAhSdy1g+BF4Dt57RR5kPd6CTwJD1p9QCC1eVQ+xEcnGGyPgXg@mail.gmail.com>
Subject: Re: [PATCH v2 06/15] cpuidle/riscv, cpu/hotplug: Update name &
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

On Tue, Dec 8, 2026 at 2:01=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The RISC-V SBI idle driver registers its hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but its state name ends in ':online'. This is
> misleading because this state belongs to the STARTING section, whose
> callbacks run with interrupts disabled, and not to the ONLINE section.
>
> Change the suffix to ':starting', following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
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
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidl=
e-riscv-sbi.c
> index eacffd4c02fe..94e9c54ebdd6 100644
> --- a/drivers/cpuidle/cpuidle-riscv-sbi.c
> +++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
> @@ -144,7 +144,7 @@ static int sbi_enter_s2idle_domain_idle_state(struct =
cpuidle_device *dev,
>         return __sbi_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
> +static int sbi_cpuidle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -154,7 +154,7 @@ static int sbi_cpuidle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int sbi_cpuidle_cpuhp_down(unsigned int cpu)
> +static int sbi_cpuidle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(sbi_cpuidle_data.dev);
>
> @@ -175,9 +175,9 @@ static void sbi_idle_init_cpuhp(void)
>                 return;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/sbi:online",
> -                                       sbi_cpuidle_cpuhp_up,
> -                                       sbi_cpuidle_cpuhp_down);
> +                                       "cpuidle/sbi:starting",
> +                                       sbi_cpuidle_cpu_starting,
> +                                       sbi_cpuidle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
>
> --
> 2.43.0
>
