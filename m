Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046007;
	b=fPgC/K4cJM85c5wkLFChE4BaViF2lUV6i90qZjxVxsTvFzfG334Z/Rx10CFtyTL9XfrD
	 ir+Pm49znjUIkDRepcnqrTlK/eb7KcZSDBKcFqd4K0hcsONbh1NkfeeFbifbcDPLx09IO
	 JWm4g2D59+96cb9lWbxTytXLFbK+fQq2igYdIk07cNOnO99CeAzIbSWAmRUq69+3gT9fe
	 Y5rObaL7wHww4Er1+UsEJpkqUlcYP9hLqXQbjppCA2Mmmk5VRsZ8jQAJjkBcOQZxii04h
	 a7V1jY0ZYVd6hg60468v7YzibLPdErZduQS5UUr41AgOa9yQRNhvhV2rDHab5xhfaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=V6MsjmIVovRWGtdbuHGEwSG9RnieBBWLDbBB5Rd/5cY=;
	b=uHT17Vktfu3itrKqYfpn+0oj5zKz0XDZwMI8C5NavMZ545On1pPW6lRIq+D8/ujCwQkJ
	 Q7ghqqJ0fSNyt1EXB/6B4hvklD64ZY+pb4KYyVnYucRgOZdsXRlDVVIAOpY4PKHaHAc8D
	 bxLL41zkZ/BcNLgnROGitdru8GzlKS1niDWME1+tc09uqv2vSp3AFs36xdBlKoqE9dKrn
	 LDhgfTXYN9mQSzDfdXW/ZZy5Sxk+ZqLEwF988PUiG3+vhuoI8qPJLL/kNLd90qcFUjhua
	 O1iYOKhIuI12T7l9RXX8s2RNwvZroUWr3k1oknMR9wsBlobUciTufAJIxFlWXr8NrGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHp+51OZ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF503606A338
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 17:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF503606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHp+51OZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3630780eec.1
        for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 09:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046006; x=1798650806; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V6MsjmIVovRWGtdbuHGEwSG9RnieBBWLDbBB5Rd/5cY=;
        b=iHp+51OZXZlLkA7MA10mfxHJIRFlEP55+LLM73falbmZiZrdf4mLJ0NOaF005WfWQO
         esx+uSbXQ28EFRDx91kFrVtHIxIPM8hRAPn7qlPl0lu3Mt/Q4n1GCkX/DxbM24F8mRjU
         PJANUB2OM4RgPqrZmDfUPLQRHI010nqog3xR9UgVe8sIH0tLH6Q2dRqGxhtsYKeHJHo+
         bE9hwezkjqGhkh8wo3NTXiDV//J/WhwGJJhKi6LYBap5sYexMhFqdRLJL8KLfhyceaEV
         eGwgZ5vM6d++yZrW3Jz4/eUGx5TJFt9YasTP+vZgyCDx03i5LCfjM+eQE6uLFMW56EQv
         LwVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046006; x=1798650806;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V6MsjmIVovRWGtdbuHGEwSG9RnieBBWLDbBB5Rd/5cY=;
        b=tLsYjZP5sJnQEpgsdbAyGlXDU8L+jrHV6sfa9/VFrtD97c1Y3ZzQasVLR41JhcaDQs
         /jlfGbAVnErFBprPuhUgFYjvfsTJ//PZEQBvCMY1fURiyjDN9F6/yCmrRhzSrKqOzdp1
         pat2S5rRACXGl3YJdMXA9OlxqqgWjyHwjkn4OY+a+3BFu6qgtvvgL+vxOTFtBIwU/aEj
         xm/DzkzGhef9QMDiDCKQlqLgXnN7eCCRfiHdeqBPEbTieaV0UjkwH+WJzKYoP09+L83p
         Pbf0twdQkwejb2dVMnhyXoXp/+urdqKqFEVCMFFoEoBQBNGMyFnkWRe26wkIgsw0a4kD
         cbIw==
X-Forwarded-Encrypted: i=1; AL+hErH1KDTQ0pEm+l3cCl1zUT38nud9YWI7a5uxfc1BFoAXwPA8ZfYZnpdmCwb1K3g33ReGZW0/KGBb6n9B@vger.kernel.org
X-Gm-Message-State: AB4q+uG8ph3HqlazlhHUCEP0Kg0CqRJd3CrnnipIMEpZubRQ/Z4bueG/
	A3yXg6kQ9BQqsmKcl3Cyg/PQ2tFHvwdw43N21j4ruaAB9aU7Z20H7FlSk8UhQab1GkUAcEgl
X-Gm-Gg: AZFdTZdwjM0vZVVlEKMyYvEpypGve3mfYKI88eqn4MwzylXUyJhWRscdVPfKbAAfYxH
	uozxCZnHNcu3yWFLkpa48reh//rGVGWFgMWbo9cQ9h499ntkIlK69I5QMmyn12ta87xkkxqe5R9
	pOryk8IGRMwKvTQIcQNGMVabso77QVN5OG+W9STH9aId5Bt9TgB1V1jrA2qbQK5SHEx8VOItaYX
	0g1tsFNsq15RLndo8XkxYaHUL/Ea/UYW2Zghv+5IBzB/OdANIAE3WrR/9J81vFJwOx94jnLtfFq
	t9SU4rJhygN3N1n1+WxmPOj/ZfSAdi82U1EekzweVRa/QCBxwzRaMnDwYdkyJAgSvqw0uKu6VgG
	M/qtnk3ph+1f/1jbGIebEpRQvNxicMHknCk9oivqpW4fh0s/c0NHAd6j2tu5+v7L+d+5kG28iaL
	7BLihBIvuNpnuX1ilg/8/b/qNUTkRSJqOs/Q/jWpzoiJffC7vuflbZ5Xp76m7tW4z7lgX+cTkoF
	kZvSud+YTCIDsEGHgZSimuAe8wBY/j0qCx8/xukTR8Tq2E1DaPz2j0qtKu8QA0bRdtSYJyAB6j1
	B8CG/YPtIl2E2dPIXyPIs4UQ4ouW23ozCSrJ5reK+pZ0vzcYUvvyHVRMky81JGDwWE3WZ9OX7Qk
	GRxrSmoO79CAKhWZqfOgbql+tCjwjK8P8klR7kELtzMPJa1TfoO8t/5xGQu4giWHlbJ+It2Vkhg
	==
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr8872831eec.5.1798046005685;
        Wed, 23 Dec 2026 09:13:25 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm9286206eec.23.2026.12.23.09.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:13:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: D. Wythe <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Sidraya Jayagond <sidraya@linux.ibm.com>,
 Mahanta Jambigi <mjambigi@linux.ibm.com>,
 linux-rdma <linux-rdma@vger.kernel.org>,
 linux-s390 <linux-s390@vger.kernel.org>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, netdev <netdev@vger.kernel.org>,
 linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] net/smc: update link references in smc_cdc_msg_validate()
Date: Thu, 24 Dec 2026 01:13:22 +0800
Message-ID: <179804600230.15224.2905119918173848002@mail.gmail.com>
In-Reply-To: <179804542085.3287.8006338285816503365@kernel.org>
References: <20261223170145.74857-1-zhuruofan.zrf@alibaba-inc.com>
 <179804542085.3287.8006338285816503365@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

Thanks for the note. The missing information:

- How it was discovered: found during a source-code audit of net/smc
  (static review of smc_cdc_msg_validate() and link lifetime handling),
  not from a production report or syzbot.

- Triggered or theoretical: triggered in a local QEMU/KVM guest on Linux
  7.4.0-rc7 with KASAN enabled. A custom AF_SMC PoC establishes an SMC-R
  connection with two links, uses a userspace tap relay to rewrite a
  link1 TEST_LINK_V2 RoCEv2 packet into a CDC SEND with
  failover_validation=3D1/seqno=3D1/token=3D2, and closes the victim socket.
  smc_cdc_msg_validate() then sets conn->lnk =3D link1 without proper
  refcounting, link1 is torn down while its QP/receive path is still
  active, and a subsequent SEND causes:

  Oops: divide error: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:smc_wr_rx_tasklet_fn+0x326/0x9c0
  Kernel panic - not syncing: Fatal exception in interrupt

  With the patch applied, the same PoC completes without the divide
  error/panic.

The trimmed reproduction log with the crash trace is included below:

[    0.000000] Linux version 7.4.0-rc7 (zhuruofan.zrf@codescanner-common01116=
1120039.ea134) (gcc (GCC) 10.2.1 20200825 (Alibaba 10.2.1-3.9 2.32), GNU ld v=
ersion 2.35-12.3.al8) #7 SMP PREEMPT_DYNAMIC Wed Dec 23 17:56:42 CST 2026
[    0.000000] Command line: console=3DttyS0 panic=3D1 nokaslr oops=3Dpanic=20
...
TARGET_B_S2C_TESTLINK psn=3D16752641 len=3D102 icrc=3DOK calc=3D3e920347 act=
=3D3e920347
MUTATED_TESTLINK_TO_CDC token=3D2 seqno=3D1 failover_validation=3D1 psn=3D167=
52641 dqpn=3D0x11
PKT B_C2S len=3D102 op=3D0x04 dqpn=3D0x11 psn=3D12479343 smctype=3D0x27 smcle=
n=3D44 icrc=3DOK calc=3D891edf58 act=3D891edf58
PKT B_S2C len=3D62 op=3D0x11 dqpn=3D0x11 psn=3D12479343 smctype=3D0x1f smclen=
=3D4 icrc=3DOK calc=3Dae11ed61 act=3Dae11ed61
PKT B_C2S len=3D62 op=3D0x11 dqpn=3D0x11 psn=3D16752641 smctype=3D0x1f smclen=
=3D4 icrc=3DOK calc=3D072836f5 act=3D072836f5
PKT B_S2C len=3D102 op=3D0x04 dqpn=3D0x11 psn=3D16752642 smctype=3D0x27 smcle=
n=3D44 icrc=3DOK calc=3D93dcf527 act=3D93dcf527
PKT B_C2S len=3D102 op=3D0x04 dqpn=3D0x11 psn=3D12479344 smctype=3D0xfe smcle=
n=3D44 icrc=3DOK calc=3D823cd15c act=3D823cd15c
PKT B_S2C len=3D62 op=3D0x11 dqpn=3D0x11 psn=3D12479344 smctype=3D0x1f smclen=
=3D4 icrc=3DOK calc=3Da6b4caf6 act=3Da6b4caf6
PKT B_C2S len=3D62 op=3D0x11 dqpn=3D0x11 psn=3D16752642 smctype=3D0x1f smclen=
=3D4 icrc=3DOK calc=3Dd6da5456 act=3Dd6da5456
SENDING_CLOSE_CMD_VICTIM
[CLI] close cmd rr=3D1 cmd=3DC
[CLI] closed victim socket
CTL type=3D2 a=3D0 b=3D0
[    4.278907] Oops: divide error: 0000 [#1] SMP KASAN NOPTI
[    4.279299] CPU: 0 UID: 0 PID: 37 Comm: kworker/u9:1 Not tainted 7.4.0-rc7=
 #7 PREEMPT(lazy)=20
[    4.279823] Hardware name: Red Hat KVM, BIOS 1.16.0-4.al8 04/01/2014
[    4.280223] Workqueue: rxe_wq do_work
[    4.280507] RIP: 0010:smc_wr_rx_tasklet_fn+0x326/0x9c0
[    4.280861] Code: 02 00 00 48 89 fa 48 c1 ea 03 0f b6 14 1a 84 d2 74 09 80=
 fa 03 0f 8e ee 04 00 00 8b 8d 60 02 00 00 31 d2 48 8d bd 20 02 00 00 <48> f7=
 f1 48 89 f8 48 c1 e8 03 80 3c 18 00 0f 85 b7 04 00 00 48 8d
[    4.282013] RSP: 0018:ff1100006c808ad0 EFLAGS: 00010246
[    4.282351] RAX: 0000000000000004 RBX: dffffc0000000000 RCX: 0000000000000=
000
[    4.282809] RDX: 0000000000000000 RSI: 0000000000000246 RDI: ff11000011238=
aa0
[    4.283264] RBP: ff11000011238880 R08: 0000000000000001 R09: ffe21c000d901=
147
[    4.283716] R10: 0000000000000003 R11: ff1100006c808ff8 R12: ff11000011238=
880
[    4.284168] R13: 0000000000000004 R14: ff110000110e9108 R15: ff1100006c808=
b68
[    4.284656] FS:  0000000000000000(0000) GS:ff110000e2a2e000(0000) knlGS:00=
00000000000000
[    4.285219] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[    4.285619] CR2: 00000000004c3394 CR3: 000000000fc46001 CR4: 0000000000771=
ef0
[    4.286073] PKRU: 55555554
[    4.286258] Call Trace:
[    4.286426]  <IRQ>
[    4.286568]  ? __pfx_smc_wr_rx_tasklet_fn+0x10/0x10
[    4.286887]  ? tryinc_node_nr_active+0xde/0x150
[    4.287204]  ? __pfx_try_to_wake_up+0x10/0x10
[    4.287502]  ? __pfx_wake_up_bit+0x10/0x10
[    4.287768]  ? serial8250_default_handle_irq+0x7b/0x140
[    4.288120]  ? serial8250_interrupt+0x102/0x160
[    4.288417]  tasklet_action_common+0x1fe/0x7a0
[    4.288707]  ? handle_irq_event+0x10d/0x1c0
[    4.288979]  handle_softirqs+0x1ca/0x620
[    4.289244]  do_softirq+0x3f/0x60
[    4.289462]  </IRQ>
[    4.289606]  <TASK>
[    4.289750]  __local_bh_enable_ip+0x66/0x80
[    4.290017]  __alloc_skb+0x74d/0x8b0
[    4.290268]  ? _raw_spin_lock_irqsave+0x86/0xe0
[    4.290567]  ? __pfx___alloc_skb+0x10/0x10
[    4.290830]  ? _raw_read_unlock_irqrestore+0x16/0x50
[    4.291145]  rxe_init_packet+0x165/0x670
[    4.291404]  prepare_ack_packet+0xbd/0x890
[    4.291672]  rxe_receiver+0x2773/0x8880
[    4.291920]  ? update_cfs_rq_load_avg+0x5a/0x570
[    4.292221]  ? __pfx_rxe_receiver+0x10/0x10
[    4.292488]  ? _raw_spin_lock+0x80/0xe0
[    4.292736]  ? __pfx__raw_spin_lock+0x10/0x10
[    4.293016]  ? __pfx_update_se+0x10/0x10
[    4.293275]  ? raw_spin_rq_lock_nested+0x15/0x30
[    4.293575]  ? pick_task_fair+0xce3/0x19b0
[    4.293838]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[    4.294157]  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
[    4.294479]  ? hrtimer_start_range_ns+0xa7/0x260
[    4.294787]  ? __pfx_rxe_receiver+0x10/0x10
[    4.295055]  do_work+0x143/0x470
[    4.295271]  process_one_work+0x703/0x1110
[    4.295539]  ? move_linked_works+0x125/0x2a0
[    4.295815]  ? __pfx_process_one_work+0x10/0x10
[    4.296105]  ? _raw_spin_lock_irq+0x81/0xe0
[    4.296376]  ? __pfx_do_work+0x10/0x10
[    4.296623]  ? assign_work+0x11d/0x3e0
[    4.296866]  worker_thread+0x4b7/0xb30
[    4.297110]  ? __kthread_parkme+0x95/0x180
[    4.297382]  ? __pfx_worker_thread+0x10/0x10
[    4.297663]  kthread+0x2e8/0x3c0
[    4.297883]  ? __pfx_kthread+0x10/0x10
[    4.298131]  ret_from_fork+0x3b3/0x630
[    4.298389]  ? __pfx_ret_from_fork+0x10/0x10
[    4.298670]  ? __pfx_kthread+0x10/0x10
[    4.298916]  ? __switch_to+0x53c/0xdc0
[    4.299169]  ? __pfx_kthread+0x10/0x10
[    4.299419]  ret_from_fork_asm+0x1a/0x30
[    4.299681]  </TASK>
[    4.299832] Modules linked in:
INJECT2_LINK1_SEND dqpn=3D0x11 last_forwarded_psn=3D16752642 next_psn=3D16752=
643 len=3D102 write=3D102 errno=3D0
[    4.300669] ---[ end trace 0000000000000000 ]---
[    4.300969] RIP: 0010:smc_wr_rx_tasklet_fn+0x326/0x9c0
[    4.300972] Code: 02 00 00 48 89 fa 48 c1 ea 03 0f b6 14 1a 84 d2 74 09 80=
 fa 03 0f 8e ee 04 00 00 8b 8d 60 02 00 00 31 d2 48 8d bd 20 02 00 00 <48> f7=
 f1 48 89 f8 48 c1 e8 03 80 3c 18 00 0f 85 b7 04 00 00 48 8d
[    4.300974] RSP: 0018:ff1100006c808ad0 EFLAGS: 00010246
[    4.300975] RAX: 0000000000000004 RBX: dffffc0000000000 RCX: 0000000000000=
000
[    4.300983] RDX: 0000000000000000 RSI: 0000000000000246 RDI: ff11000011238=
aa0
[    4.300984] RBP: ff11000011238880 R08: 0000000000000001 R09: ffe21c000d901=
147
[    4.300985] R10: 0000000000000003 R11: ff1100006c808ff8 R12: ff11000011238=
880
[    4.300992] R13: 0000000000000004 R14: ff110000110e9108 R15: ff1100006c808=
b68
[    4.300993] FS:  0000000000000000(0000) GS:ff110000e2a2e000(0000) knlGS:00=
00000000000000
[    4.300996] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[    4.300997] CR2: 00000000004c3394 CR3: 000000000fc46001 CR4: 0000000000771=
ef0
[    4.300998] PKRU: 55555554
[    4.301000] Kernel panic - not syncing: Fatal exception in interrupt
[    4.306983] Kernel Offset: disabled
[    4.307214] Rebooting in 1 seconds..

Thanks,
Ruofan
