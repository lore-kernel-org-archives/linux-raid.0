Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195460;
	b=NQsEa9KQDYftN3OFRBnSxvUBZv6n/GrdZ1/A1X6mqDl67dPqWY/+or6T0qlcb6kgdp4h
	 EBoBhqL3UqzchxuoHyp82McKqeZfCMzM0z4viazSHWNqMyTOpbb8Gx2rqrGszo66RuM8R
	 WzbbJE0FOZBz+QkKbLXY+o+Wzed4OLX8MAQXCIaviw3T3JovBk5HpW45uIZka6vAQEE1z
	 xSCUyizh3Zy9euOPg/EGuFXfyeDlw9mOot9srYTIWtX4Q3fW70X1v0Q1DZVBdgNo/8a0t
	 evvm+SODIrXKQOu1qSldF5BtnWO4RHzdi32927RUozqjI72I4Z/uj83WY3CcG+obAFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
	b=riC+3MSDikA4gPvdNtxJiTx+qLs51BNO1su56PzXaxXXywa5gfWlEs3Ck7wS4U8O5qr4
	 S8A7zx09w7GleZ6u9WUpfE/YtXxAy6sEqxPg9eHZhlObT/g7rxPP+Gi4NDryASlAv8hA4
	 RWXV0FaJ7pB8SIPQk18TkJeSsFiLGQ+lT2MgX0LF1EqeaX8cKWOOjK+RxbAsn34IR3woZ
	 OMVvpKurncZuiuVvbSd+snn4KXNg5dx4MeKgCpn6hdzvJODkauojivbbSgYUTS04gpztY
	 eAZ6HKvcUP4yKU+++Sei2DzGt+RjU8f3cP3fN624aC9A4RcTuxJuXNO9CHVkfcWPWJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kakd8SO6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EAC606A323
	for <linux-raid@vger.kernel.org>; Wed,  2 Dec 2026 07:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7EAC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kakd8SO6
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-6e560e00a86so7632566eaf.1
        for <linux-raid@vger.kernel.org>; Tue, 01 Dec 2026 23:10:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796195459; cv=none;
        d=google.com; s=arc-20260327;
        b=f0CIvsbWffRUUIxneKYbHAnkcjrFYwVCPg98xJgSfNoJ1RKT1OMcWp2w9q26OXLNLi
         kPQc3x7F8pBrp2owf3fn/1YeT9YuDb6tt9hZY2SsgCSEXN80cHUpF3T/8gGVF3ITb6qX
         3IJL7i0SiCjksas1odTJXcQZwcoZ3Lur3jnvHbQD72kT1y8A4yLjPKcex+SD6s64wlu2
         22/ZR18oJYnzAJOXGidoOwm9mNCFoFR2tmwOQDtfGLwldUoD3YgpATlkxuT3EaJ/1bNA
         izDd3xpSF3wbXCRq+KsgSKYNKSYuBFR7yPDQkW7CVorCdWYAjo4SyCRQjwfE42U7xVIz
         LLaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        fh=71zv4lkbpNjUB5Yw4neaU1+niWsAmA8WDEfHsknR2gk=;
        b=SLxuLGsH78QCFETPiKzVMn5JRznV97Fz7ZkftVIk3jacGWwB6VT+cx6zqYsGQ1aOvS
         PtEIOh5D3afHVU1Y7AdQ2Pv9Iu0T/DjZ8fKzx+Rvooh0BkvG5uSmmcJPfryfJLcZ1g5S
         rFONyFLoOXHdOaEHxO860z9zAU8aC+WPZOg9rht9BydZ/rnOlZkueRKyz56pyXZKSX1U
         4YpoWj8LL7cIGf81kkAYhLcHeruOODrC6Q9J8/6cDYIRbd1iTmnkH6lWyanpMEe1chc/
         PgYl2E2+EH8k0fGs6tMMyVpcJkZuBB51fEmFp5vuuXZYuBVJL5miO2fVShZLu/vH85+O
         FXAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195459; x=1796800259; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        b=Kakd8SO6bw0kNLhG8o/U730orvi6ltPHUDk3m4QXi/f+BKD1NRCsGk1Nh23yyewNoq
         Q56+g+OWZk3LUXdXFu5HdFkATYC9r+Lum7dCtZYa47s4upnAQO9qyX4RzdO4gP2XXUhv
         Tj5HLgI83aT81PnbeyN6q8HmDad0s9pZ4P3I9HMkvHRiFIPjwqcUewFPsqWOaz6KuNV0
         4dgfhKVXOENXOeeivNsowmTxJQa1kxIcW+gRfKSEo78XfZ3re4dk/7CiEV33mmU5UksS
         N1SOxT7gZpj/WbHv9AQB7aWjXbhmlq0dEWMccPi/mqM/YaJTRSaMPabPUfLeC2YzUExi
         cosQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195459; x=1796800259;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=krTEaFUxj8OSakyimM8XP16RSUwvBco4stujpND8am4=;
        b=N0L6jljQkJyiUhYfGc9GmIIXMpNy+bnK9KVK1/iDlW7I7sj7YTcfqEGYD17kfUcU6T
         Ptn++FTex9vGv2IpG4Wabp65IMY8pOpYWhi875yCglcYJuxgMtb2cFgQVIh86Z52AUCa
         fwkqpk/mc+l+aBXnuN7ZO5aYx8Lu7ntJjhkopmgaH71VZnuS3Mbu6lLNtUf/UQOc6juW
         tN4vtniDTzOODmqArT2RCXnWP03GGXaAahs1HyZgZISRrcy7WhPUSOHi7qinslrurzZe
         TAGYAO8JtEj0cQgO7XR57ojL4h0BMNamUlThj/oKl3FpLXDNZK+tyehcy4flNzMspecn
         WPog==
X-Gm-Message-State: APuU4Z9EIce4tCjQxDviVp6qBNP+RqGkWaG0GS2CDIK08v5Udq16nm8u
	U/7O/e7E0aJc/jjeOAjWRc6uiUe3tno9z6oEHImHpbTHA/id2cfp6CjhVgn2b0jj4UpC91GaOCe
	n2A+tqdwF7oqkFtmleeGr7vPzEv8kJyE=
X-Gm-Gg: AZFdTZdz1I2XASuxtAs6xQoxN16ESZ1JpqAEmqjhHzym2lxfdOnuDch6n2vazEi4kIX
	4vSduGrfSgpHWFMA12r7BsFihGOCdFI18IqhHz1CgjRP4CyWibCfjoKRzQ4CsVk1dThgep6HB2f
	r+Fx9t5OJTM8DiNaTfgg1MSRdJudKczx5fRg/WJJLyALrBI3zTV9rMQU6yMl1o5PHt49z6A+j20
	efg5dORoU9TcfpZA6/HXGMPs4a8Z9TtXxpCrKa0FHHYNcwyYtUezOJMDusXJj3JXYMzdW7czpia
	da/DhQEvYe4Xi4GxFL5UcYnqft0Ou1RE0GiA+eri4UaDr1nqRz3G6WIzSemsMHBMws6uFiTPxDH
	kuEzNRl9PQl+JIPnYB71ejHJ99UHS4kIL9aHxPo8Nd6KRkd89S7LufPLt8ze9dhflrbG5YbfHHj
	uf3IPAsXEAejIh6RnYOf4JBJm0C9ctHmh99MAeHA/E7dsPFC7fcS/G
X-Received: by 2002:a05:6820:2226:b0:71a:ff0f:27d3 with SMTP id
 006d021491bc7-71b395d5721mr37953231eaf.68.1796195458466; Tue, 01 Dec 2026
 23:10:58 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5byg5pmT5a6c?= <rabbitrogi@gmail.com>
Date: Wed, 2 Dec 2026 15:10:47 +0800
X-Gm-Features: Aa3M54qNRuMEcmewaclBS9IYyp8ox2Af4BZQFZhyFbpTaoq_s62Tt84mWLyElzI
Message-ID: <CALsN8W8-KKxMpr78_Qd9J5tXc+-dDZi7d4hM4rzwDmEJJbdurg@mail.gmail.com>
Subject: [BUG] dm-raid/raid1: IRQ stack overflow in bio completion during
 fstrim on NVMe
To: dm-devel@lists.linux.dev
Cc: linux-raid@vger.kernel.org, linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This is a plain-text resend. The earlier message was rejected by the
lists because it contained an HTML part.

Ubuntu Launchpad bug:
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2179436

Running fstrim on an XFS filesystem located on an LVM RAID1 logical
volume backed by two NVMe SSDs can overflow the x86_64 IRQ stack and
panic the kernel.

I reproduced this on Ubuntu 6.17.0-14-generic and 7.0.0-44-generic
kernels. The kernels were not tainted. Ubuntu's default weekly
fstrim.timer was sufficient to trigger the original panics; no special
application workload was required.

Reducing the dm-raid device's discard_max_bytes avoids the panic in
repeated tests and appears to bound the problematic bio-completion
chain. This is a workaround, not a fix.

Only Ubuntu distribution kernels have been tested so far. I have not
yet reproduced this on an unmodified upstream/mainline kernel.

Affected versions
=================

- 6.17.0-14-generic (#14~24.04.1-Ubuntu)
- 7.0.0-44-generic (#44-Ubuntu), Ubuntu 26.04 LTS

Hardware and storage topology
=============================

- Dell PowerEdge R640
- Two Samsung MZPLJ12THALA NVMe SSDs
- No hardware RAID controller in this storage path

The filesystem stack is:

    XFS on /export
      -> LVM RAID1 logical volume (dm-raid, raid1)
        -> dm-linear rimage/rmeta mappings
          -> partitions on the two NVMe SSDs

The RAID1 members are in sync. No MCE/EDAC errors or NVMe media errors
were observed. The same failure occurred on multiple CPUs and across
several boots.

Reproduction
============

WARNING: These steps can panic the machine. Use them only on a test
system or during a maintenance window, with a working console and
crash-dump/recovery mechanism.

With the default dm-raid queue limit:

    discard_max_bytes = 2199023255040 bytes (approximately 2 TiB)

running:

    fstrim -v /export

was enough to trigger the panic in multiple independent tests. The
default weekly fstrim.timer also triggered it.

The failure is more reproducible with a value just below 4 GiB:

    echo 4294963200 > /sys/block/dm-X/queue/discard_max_bytes
    fstrim -v /export

Replace dm-X with the top-level dm-raid device. This setting caused
the panic within seconds in two separate tests.

Actual result
=============

The kernel reports an IRQ stack guard-page hit, followed by an oops and:

    Kernel panic - not syncing: Fatal exception in interrupt

The following is an abridged trace from 7.0.0-44-generic. Register
dumps, kernel addresses, and dozens of repeated callback groups have
been omitted.

    BUG: IRQ stack guard page was hit ...
    Oops: stack guard page: 0000 [#1] SMP PTI
    CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.0.0-44-generic #44-Ubuntu
    Hardware name: Dell Inc. PowerEdge R640
    RIP: 0010:bdev_end_io_acct+0x6e/0x280
    Call Trace:
     <IRQ>
     dm_io_acct+0x70/0x160
     __dm_io_complete+0x1b3/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     __dm_io_complete+0x168/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     [the preceding callback group repeats dozens of times]
     md_end_clone_io+0x4f/0x140
     bio_endio+0x15e/0x210
     raid_end_bio_io+0x49/0x170 [raid1]
     r1_bio_write_done.part.0+0x3e/0x50 [raid1]
     raid1_end_write_request+0x122/0x3f0 [raid1]
     bio_endio+0x15e/0x210
     __dm_io_complete+0x168/0x330
     dm_io_dec_pending+0x3c/0xa0
     clone_endio+0x94/0x1d0
     bio_endio+0x15e/0x210
     blk_mq_end_request_batch+0x142/0x680
     nvme_pci_complete_batch+0x57/0x70 [nvme]
     nvme_irq+0x87/0xa0 [nvme]
     __handle_irq_event_percpu+0x59/0x230
     handle_irq_event+0x36/0x90
     handle_edge_irq+0xd3/0x1a0
     __common_interrupt+0x50/0x160
     common_interrupt+0x51/0xe0
     ...
    Kernel panic - not syncing: Fatal exception in interrupt

On 6.17.0-14-generic, the same IRQ stack guard-page failure occurred
with RIP in __slab_free and with __dm_io_complete, dm_io_dec_pending,
and clone_endio in the IRQ portion of the trace.

Expected result
===============

A legal discard size or queue limit must not overflow the IRQ stack.
Deep bio completion chains should be flattened, deferred, or otherwise
bounded rather than recursively consuming the interrupt stack.

discard_max_bytes experiments
=============================

Each "pass" below means one complete fstrim invocation over the same
XFS filesystem. A crash is probabilistic near the boundary, so a
single pass is not considered proof of safety.

- 16777216 bytes (16 MiB): 1 pass
- 134217728 bytes (128 MiB): 1 pass
- 536870912 bytes (512 MiB): 4 passes
- 1073741824 bytes (1 GiB): 6 passes
- 1342177280 bytes (1.25 GiB): 3 passes
- 1610612736 bytes (1.5 GiB): 3 passes
- 1879048192 bytes (1.75 GiB): 3 passes
- 2147483648 bytes (2 GiB): 1 pass and 1 panic
- 4294963200 bytes (4 GiB minus 4 KiB): 2 panics
- Default, approximately 2 TiB: multiple panics on both affected kernel series

At 16 MiB, bpftrace tracing of bio_split during one fstrim run counted
587762 discard-related splits, with most split sizes at the configured
16 MiB limit. During that test, upper-layer discard bios up to
approximately 4 GiB were still observed being split.

This suggests that the limit changes where bios are split and appears
to bound the problematic completion chain. It is not simply reducing
the duration of one hardware interrupt.

Workaround
==========

Setting the top-level dm-raid device's discard_max_bytes to 1 GiB has
survived six complete fstrim runs:

    echo 1073741824 > /sys/block/dm-X/queue/discard_max_bytes

I also installed a device-specific udev rule so the value is restored
after reboot or device reactivation. The weekly fstrim timer remains
enabled.

This is only an empirical workaround. In particular, 1.75 GiB passed
three tests while 2 GiB later crashed on a repeat test, so the exact
boundary is timing-dependent.

Additional observations
=======================

- Full kernel logs and vmcores were captured with pstore/ERST and kdump.
- The failure occurs in interrupt context while completing NVMe
requests, not in the fstrim process's own stack.
- The trace shows repeated synchronous parent/child bio completion
callbacks through DM core and md RAID1.
- No storage-media or machine-check errors were found.

Possibly related historical fix
================================

Commit c8156fc77d07 ("dm raid: fix updating of max_discard_sectors
limit", 2019) described nested clone_endio callbacks and stack
corruption for an older dm-raid queue-limit bug. I do not know whether
the current failure has the same root cause, but its failure mode is
similar enough to mention.

Data available for maintainers
==============================

Sanitized log excerpts are included above. Full raw logs and
compressed vmcores are retained locally. Because raw logs and
especially vmcores can contain site or application data, they are not
attached publicly; selected evidence can be shared privately with a
trusted maintainer if required.
