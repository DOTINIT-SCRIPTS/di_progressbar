const container = document.getElementById('progress-container');
const bar = document.getElementById('bar');
const label = document.getElementById('label');

window.addEventListener('message', (event) => {
    const data = event.data;

    if (data.action === 'start') {
        container.style.display = 'block';

        label.innerText = data.label;

        bar.style.transition = 'none';
        bar.style.width = '0%';

        setTimeout(() => {
            bar.style.transition = `width ${data.duration}ms linear`;
            bar.style.width = '100%';
        }, 10);
    }

    if (data.action === 'stop') {
        container.style.display = 'none';
        bar.style.width = '0%';
    }
});