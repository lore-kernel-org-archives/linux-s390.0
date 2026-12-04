Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387995;
	b=LckC4eBUuIJrFHdVfGrxaJx7vjWZviDoa4JyMWayafXF1sheRDF6AcvjlJuXOHVHI6OC
	 v6E2rxqoAKMR+j733geUN3mlfA8541HruSYjliX5efp3HaAEnm/8mepxIouJkDwyYdgRy
	 pOfH3SD/W20osNTzMbs3qZcECqO3vbppKTeMC5Ylgqo5MX1fSBP+rl57H9yIpiaD4dPHS
	 iA19jQKv1JpFgb9bZCC4xn03XlVaqGHvTrwocobM7mR/SbirOoCc9+OmHZdQYFOAKbLMX
	 sk2+QQTpvpb8y+gW+qCNkX7zyGqUFGkyE3m84y4q0pSV/u+WZ0bGED9lJbDErk2k95Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387995;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=im0hMIkpTEYMcpZ8VGz4ik5jluaiuyHnHe44m7tXjg8=;
	b=ARIyZ3vpj0fwQr7dOR08J08gY/JSIZt8Fbt4/EIU/pmtqjvTKU/4P54R2X15gM3NnNR6
	 nkeVLrARuOHj3wq7MYnq82mJgaPoXRNlx5GRr9l0NafuCxDO397PynjIemwYmkfjhi5Ht
	 1fl7IHCyQLRKvdNudTgZcERxUS/uzj1MbvyS1dSugVrqQ4iPpY3GBPgjs1yH1nSeRAk4X
	 lmYl76t//f+AaAqH8iPBDSmPenotwsmM1/maqkeRXYCWRVzV2i1y/pIgJ9syRg57ILIkF
	 3sPGpMhThAGjuan8dOKfwPziaJKelkrDTGunjInDm53OnpvhE0GZUTmT9gfH/ZM1PFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oL2N+iJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA58D606A33D
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 12:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oL2N+iJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA571F00A09
	for <linux-s390@vger.kernel.org>; Fri,  4 Dec 2026 12:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387995;
	bh=im0hMIkpTEYMcpZ8VGz4ik5jluaiuyHnHe44m7tXjg8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oL2N+iJX1aj1XeWYwZ7chJXRMh8Y5+fOT3VcN9MTHZJW0a/XePoDaPHeuGEBOtI8N
	 KrpKPxQ5TrJcNmGOnpHqjeqma7nzdy2SvwrTWfKCMm5fHuz+bSRpCJRfzJvE59dL7V
	 pU8fZPxjQ0kdTZ2WvJxgyo9Xm8shCxYek5X3+FCGw0KsRq8Jm7oLPTFH1I1sKjcXE7
	 UhEyrewx7/UApCcC7AsnE9ckVqIcOws9YsbdM/CR7OmrKxM3Mo39SFIwM5TttUCQeX
	 617mAu6iRVkx/PQjDLzVN5bd5VW4ntRDx/JanJPI2KkUxMAnmxAA0gBx2q+4BSJQwj
	 XHpnPXpDIzB0A==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c14f7768acso492934e87.3
        for <linux-s390@vger.kernel.org>; Fri, 04 Dec 2026 04:39:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpRegG/JMLn+adQyx2xL87zIleLJAlnlI73AQ1+3roKrTm0N2njyCP9X1pkPm4vdFpWVjyGG5P0PMl@vger.kernel.org
X-Gm-Message-State: APuU4Z9CPZfdUv4smMCFGanQ2LZUFhpR2useBmGhU67VUYYtPR90l5j7
	3vjMGV7fKlHdQhSruxX344SahT7qNTH854n41ljgbAmw2PNIjO4HaLxzK/tzfbZ+kfbgy5bG1zt
	iTHBzGsK4XpIQ9yePGam3e1Uk20ScTag=
X-Received: by 2002:a05:6512:3c92:b0:5c1:4974:c15e with SMTP id
 2adb3069b0e04-5c3861c9e26mr561455e87.52.1796387992758; Fri, 04 Dec 2026
 04:39:52 -0800 (PST)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu> <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
In-Reply-To: <20261204-fix-cpuhp-state-names-v1-5-32e62361ce1d@csail.mit.edu>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 13:39:39 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
X-Gm-Features: Aa3M54rIIP06jYka1nodIcMnd9jQiS99LO3HOgJF5Y_Q686NBBlf4SHoHehmnIk
Message-ID: <CAJZ5v0hSV4Pu8oopww_pvrfXLtBVmZvG1NS6+cTdXfgE76RgQw@mail.gmail.com>
Subject: Re: [PATCH 05/14] cpuidle, cpu/hotplug: Update name & callbacks to
 match their hotplug states
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Michal Simek <michal.simek@amd.com>, 
	Saeed Nowshadi <saeed.nowshadi@amd.com>, Tanmay Shah <tanmay.shah@amd.com>, 
	Tejas Patel <tejas.patel@xilinx.com>, Rajan Vaja <rajan.vaja@xilinx.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Abhyuday Godhasara <abhyuday.godhasara@xilinx.com>, Paul Walmsley <pjw@kernel.org>, 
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
	Christian Loehle <christian.loehle@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atishp@rivosinc.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Radu Rendec <radu@rendec.net>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@rivosinc.com>, 
	Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Lukasz Luba <lukasz.luba@arm.com>, 
	Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
	Etienne Carriere <etienne.carriere@linaro.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Zqiang <qiang.zhang@windriver.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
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

On Thu, Dec 3, 2026 at 8:18=E2=80=AFPM Srivatsa S. Bhat (Microsoft)
<srivatsa@csail.mit.edu> wrote:
>
> The PSCI and RISC-V SBI idle drivers register their hotplug callbacks at
> CPUHP_AP_CPU_PM_STARTING, but both state names end in ':online'.
> This state belongs to the STARTING section, whose callbacks run with
> interrupts disabled, not to the ONLINE section.
>
> Change both suffixes to ':starting', following the naming convention
> documented in Documentation/core-api/cpu_hotplug.rst.
>
> Also, rename the registered CPU hotplug startup and teardown callbacks
> to match the states that they are associated with.
>
> No functional change intended, except for the update to the name string,
> which gets reflected in sysfs output and instrumentation.
>
> Fixes: 9c6ceecb6541 ("cpuidle: psci: Support CPU hotplug for the hierarch=
ical model")
> Fixes: 6abf32f1d9c5 ("cpuidle: Add RISC-V SBI CPU idle driver")

These two drivers are maintained by different people, so it would be
good to send separate patches for them unless you want the series to
be routed together.

> Signed-off-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>
> ---
>  drivers/cpuidle/cpuidle-psci.c      | 10 +++++-----
>  drivers/cpuidle/cpuidle-riscv-sbi.c | 10 +++++-----
>  2 files changed, 10 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/cpuidle/cpuidle-psci.c b/drivers/cpuidle/cpuidle-psc=
i.c
> index 3c48876aef85..fbb349a53591 100644
> --- a/drivers/cpuidle/cpuidle-psci.c
> +++ b/drivers/cpuidle/cpuidle-psci.c
> @@ -119,7 +119,7 @@ static int psci_enter_s2idle_domain_idle_state(struct=
 cpuidle_device *dev,
>         return __psci_enter_domain_idle_state(dev, drv, idx, true);
>  }
>
> -static int psci_idle_cpuhp_up(unsigned int cpu)
> +static int psci_idle_cpu_starting(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(psci_cpuidle_data.dev);
>
> @@ -133,7 +133,7 @@ static int psci_idle_cpuhp_up(unsigned int cpu)
>         return 0;
>  }
>
> -static int psci_idle_cpuhp_down(unsigned int cpu)
> +static int psci_idle_cpu_dying(unsigned int cpu)
>  {
>         struct device *pd_dev =3D __this_cpu_read(psci_cpuidle_data.dev);
>
> @@ -208,9 +208,9 @@ static void psci_idle_init_cpuhp(void)
>         int err;
>
>         err =3D cpuhp_setup_state_nocalls(CPUHP_AP_CPU_PM_STARTING,
> -                                       "cpuidle/psci:online",
> -                                       psci_idle_cpuhp_up,
> -                                       psci_idle_cpuhp_down);
> +                                       "cpuidle/psci:starting",
> +                                       psci_idle_cpu_starting,
> +                                       psci_idle_cpu_dying);
>         if (err)
>                 pr_warn("Failed %d while setup cpuhp state\n", err);
>  }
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
