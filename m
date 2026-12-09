Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817798;
	b=miGgtMI7NwCdro6ktp75fi4yic1ggoBnKBDbDVmjj1FO1xY80VK6e5a6EJaERhmfKZ6A
	 EKfuRqjSlUcMGUCdN7szC4W1b5LOHyYSij/A49NJfRKuC+9sX2pZ9XGS926qLXdxR5pZ/
	 5ZvcVEuoDFJJRglVrGe68cTx8AvQsrtYv1rMq3juKN+Z+K4gZllSjj4+rN1XOVPqgk60q
	 SI9SX5SDbLxrFS3WT3T9ROLmekMPIA1P98OqcDJPT6N7mW1K+uf5pI8fAvEnhCLZ5SW5A
	 uCwhnU1KJ2qJuy8HwZLG/RThKSdlqgj4cd+RuO+2+vajzumwLGOFyxDDjYegHhlMtsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
	b=HceEaSWxt8EY9ETOd5VWFjqnpzz1cdqbOQp7SElVqX2iwvEgzs/bAOh0eo9zuStrwCy8
	 zeegnpR05Eq6W5QIvY8rge28M6lLTCervcjHTnU/UqRQ0GNuQXwzQt+tm88D+Y4rZlfHl
	 7wU9xDxdfRu1qYDykzEJnteu2eFv+IepfcoI2wsRxGg6LVG8icW/E5mChVfTnYlgYtAqk
	 NjmgcruFO9xEjBz41Ro7d7SSqbeM77WK/MqXRLKaCVP0PN0jIog3JT9PyvDIqK2JiDssD
	 riEwblAAA+4uZUUvxclOrtVpsgpPK/5rzLvKBBkN+r1ngfIwD7ewqSuLOBZa6wHKfUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b="Pt/g2EUM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D249C606A336
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 12:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D249C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Pt/g2EUM
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a574bffso115257666b.3
        for <linux-s390@vger.kernel.org>; Wed, 09 Dec 2026 04:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796817796; cv=none;
        d=google.com; s=arc-20260327;
        b=hfe+d69HVNcvgJ14nGIx88D1mJ+wq0/SxhkO0jt0eMrCav2vrdqfzzZibH2CmMPVOy
         Gm76VCeBuo2WmnNeIj3epUfz7tYtcxDd3KaUSuNqziJBQ/jW1Gf6zFVAbODwDwLzlCAV
         KgRlDyYOut9GLuNqfctxy4qqYuaSFoZM1cmwO40FnsYMPYo7FF9nX9ZDven2cAz18LZR
         /GtQqn5R/ErzPL/NM0IcRYz3PwJ/PAxE3P2DMdhzJJojKk4XzzEO+eovLk2i8Yw3bHaF
         H5qI/G/4hwVAyKluoBkrr54w/xuxVhc7OwC0/tAsQGUVrAo8Mb+5y7gLwzEuQSno2XkN
         n7/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        fh=hyNz+wM2Kx05vwF7rM8mGUxGEJlHjru8ju5pcbAVUwc=;
        b=oFj0sAYrI+8G6BityHjdZTIqg+7Q/ZtlZF111YJkLgo7vBeZFggNGPiKn1Zwq8g39T
         c1mf7T5/EZE13f/p6ZK22Mz3bbml3E4vcV5/gwYBJBDHvR4vbI3BbW5fy948fz9zXi5D
         hVAP/sK2yjeHAROqPy0JKf8hk+tcS0fwBP2rTua5gZ+kRSkN3hIbn99B24foiizFPFmu
         BM15eQ4wrvwrIIyVBXTNasSLrrrwtr5FhzHR3Mh22sXMwwAl5tYQ26cC60iu2DUIpsBA
         s8KtMCejX7CUpgctSgcI0Cy2uixAjS+apjMnoOY0j+E0vmeZtguDJO+/UCyicaVfpjrI
         tWoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796817796; x=1797422596; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=Pt/g2EUM+CFOoFb5XOCL7KOY2fdI1WUfzIyDxoD2klrUufbkfxMPUWVANtwKsvv1F5
         vPcGhPQKNprkpLPSG7bXBxINwS2a849Gj6IHpqLMDCdEiMdklH2J42dRAaG+1jXIpGSJ
         bjTKssei1kYVgIRQZhYZ7uwt6KtRBJPjOlSdllwwPzF9EPSwTH2/dlZDAejwO2lQgcYP
         Ur42TdwOyvpkYujawsygIVRkYMxcX6kA2nWyA7WPea6CBoanwErpAIQkOzRn2eENUcxU
         +P7AZdlKh6zwtL+lrQGdgW54fNvqJja4U7fHCmO6eJJ1Y8qZ4siv/iSvStmkcPnXnW+C
         WVYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817796; x=1797422596;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuxwrNYseE6WnpG8LmE+k6iJ3yOwFv9G/K1sgapH4OU=;
        b=HjlJP1dzlsVs1XUWz2HJjJZbunBsZk5LvO8NqnP4BF2AJ+OdguK1RMLc5L04CekA4W
         feJQya3v/m43VafZcOldfiBouT0xtFTu11SRgOvn0yPQRe7cLAbZTcLAlVYtz2pFDdWB
         Rqb+B7tav/WZvbcz7Rs4l2zTvJ2BP8OSwwPH42viDfefj+0d8dXT+sE/mhntUBWSKw9U
         Clp6ij4V8S0d9C/wBmMKnJzYpHcp8ayGQWS9tkcpEMVJOgRZKQGFUQmZbc8hk2qj0nlY
         iTNs2IHejTbbT10E4HgZH+cOtkFwlPYVdkXR9tQsqWqEexNGC2hGhyNrzY4n4lcJyFyt
         d//w==
X-Forwarded-Encrypted: i=1; AL+hErES56Oqfs7EYWQRpLTZ9vT8ilCcleXZeE2eJ8eVQHBg+yqmSxi+mhJj8F1Hfh+57MkViyd7L7whDbMj@vger.kernel.org
X-Gm-Message-State: AB4q+uHHUsojG6HimqpvpyHuaWjAutZtWNEdehKJNPdhbTTPdOLn7aX2
	0uU0+dsXXT1jEUHyuHIuKs6HsJsyRXuC58JYcS4Kvcbts7pFt6Mwqe+B4XsNXSs52ekVhi/p5rz
	Nx92Z63oPywBeFUsonygS7fyEKwUycOg0rbXVAxtlbQ==
X-Gm-Gg: AZFdTZei11IMviiecwjtOGoCbG4FfLnv5tqAxJ/BX5dFSCXh4aA9UA4/a97MZOr5Opf
	mRz6FMc5nim24ePGLWnShD7KNR8yaWPOQHayjz8p+NtzZb3l38yWnX/nReqQINQke8ujOMNKJKD
	Mmktq9Wi7lUh9/Vmyp7M/NUzloufzOpKMkRXO6/BtHVTT469FJWSx874mAUKUdvsF8qPoQw+m8+
	8zt6E8mu5ay8bIo7JsBAtFCz5O5zcCYZhA2vRjElaiB1yMtYh7YHkb7LcWgHntEzjNVdiTLR/kX
	UPDpN+dw9lZ9TvBwXo3ix+SEr5kpnURofiXgAmqFkg9Us4qOrzaNDlp49C1V7CHaD28P4GuHNaT
	or2/Dr/ZVpUG8kH1XX4rPCB8eQsov+A3+W2XcPxhIEKJaLu2MkFGskChvi2pkAKU+lUUUavs/Uc
	VF7VB57RKSwng5vfcYKw2nQxlBEYCbNMiVcm++LQwIHUr6VktScBoqdaHBgKXRRxhQRiFDMzhBP
	rKyOVg=
X-Received: by 2002:a17:907:96a1:b0:c55:93b8:9de5 with SMTP id
 a640c23a62f3a-c55961d3cc0mr182454066b.1.1796817795872; Wed, 09 Dec 2026
 04:03:15 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fix-cpuhp-state-names-v2-0-c358f263e6de@csail.mit.edu> <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
In-Reply-To: <20261208-fix-cpuhp-state-names-v2-3-c358f263e6de@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 17:33:00 +0530
X-Gm-Features: Aa3M54q_KFHDejAGFs26CrKYwgUkrBkfpaV9bwrqftCO7l2wKOkIiTdU_f1Vr0o
Message-ID: <CAAhSdy0+dtXG8SW57i1bgv13CMzSZPoQvAu5tdRk6z85Kh8m1A@mail.gmail.com>
Subject: Re: [PATCH v2 03/15] riscv, cpu/hotplug: Update name & callbacks to
 match their hotplug states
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

On Tue, Dec 8, 2026 at 2:00=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The cpuinfo CPU hotplug callback is registered at CPUHP_AP_ONLINE_DYN,
> but its state name is "riscv/cpuinfo:starting". This is misleading
> because the 'starting' suffix denotes the earlier, interrupts-disabled
> STARTING section, and not the ONLINE section.
>
> Rename it to "riscv/cpuinfo:online", following the naming convention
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
>  arch/riscv/kernel/cpu.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
> index af84b97af3a1..2eb4bd346f30 100644
> --- a/arch/riscv/kernel/cpu.c
> +++ b/arch/riscv/kernel/cpu.c
> @@ -192,7 +192,7 @@ unsigned long riscv_cached_mimpid(unsigned int cpu_id=
)
>  }
>  EXPORT_SYMBOL(riscv_cached_mimpid);
>
> -static int riscv_cpuinfo_starting(unsigned int cpu)
> +static int riscv_cpuinfo_cpu_online(unsigned int cpu)
>  {
>         struct riscv_cpuinfo *ci =3D this_cpu_ptr(&riscv_cpuinfo);
>
> @@ -221,8 +221,8 @@ static int __init riscv_cpuinfo_init(void)
>  {
>         int ret;
>
> -       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:sta=
rting",
> -                               riscv_cpuinfo_starting, NULL);
> +       ret =3D cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "riscv/cpuinfo:onl=
ine",
> +                               riscv_cpuinfo_cpu_online, NULL);
>         if (ret < 0) {
>                 pr_err("cpuinfo: failed to register hotplug callbacks.\n"=
);
>                 return ret;
>
> --
> 2.43.0
>
>
